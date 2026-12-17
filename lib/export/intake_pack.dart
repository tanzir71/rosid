import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rosid/data/repositories/bundle_repository.dart';
import 'package:rosid/export/bundle_export_service.dart';
import 'package:rosid/features/paper/paper_repository.dart';

/// Object keys are sorted at every depth. Arrays stay in checklist order.
Object? _sorted(Object? value) {
  if (value is List) return value.map(_sorted).toList();
  if (value is Map<String, dynamic>) {
    return {for (final k in value.keys.toList()..sort()) k: _sorted(value[k])};
  }
  return value;
}

Future<String> sha256Hex(List<int> bytes) async {
  final hash = await Sha256().hash(bytes);
  return hash.bytes.map((v) => v.toRadixString(16).padLeft(2, '0')).join();
}

Future<Uint8List> packBytes({
  required Map<String, dynamic> manifest,
  required List<Uint8List> images,
  required Uint8List pdf,
}) async {
  final archive = Archive();
  archive.addFile(ArchiveFile('loan-pack.pdf', pdf.length, pdf));
  final pages = manifest['pages'] as List<Map<String, dynamic>>;
  if (images.length != pages.length || images.isEmpty || images.length > 100) {
    throw const FormatException('Check page count');
  }
  final seen = <String>{};
  for (var i = 0; i < images.length; i++) {
    final bytes = images[i];
    final name = 'pages/${(i + 1).toString().padLeft(2, '0')}.jpg';
    final sha = await sha256Hex(bytes);
    if (!seen.add(sha)) throw const FormatException('Repeated page');
    pages[i].addAll({'n': i + 1, 'file': name, 'sha256': sha});
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  }
  final digest = await sha256Hex(utf8.encode(jsonEncode(_sorted(manifest))));
  final json = utf8.encode(jsonEncode({...manifest, 'pack_sha256': digest}));
  if (json.length > 2 * 1024 * 1024) {
    throw const FormatException('Too many details');
  }
  archive.addFile(ArchiveFile('manifest.json', json.length, json));
  final zip = ZipEncoder().encode(archive);
  if (zip.length > 200 * 1024 * 1024) {
    throw const FormatException('Pack exceeds 200 MB');
  }
  return Uint8List.fromList(zip);
}

String itemKey(
  String title,
  String kind,
  String purpose,
  List<ChecklistTemplate> templates,
  bool land,
) {
  final entries = templates.firstWhere((t) => t.id == purpose).items;
  final index = entries.indexWhere(
    (item) => item.titleBn == title || item.titleEn == title,
  );
  if (index < 0) return kind == 'id' ? 'nid_owner' : 'other';
  final keys = purpose == 'bank_loan_sme'
      ? [
          'trade_licence',
          'nid_owner',
          'tin_certificate',
          'bank_statement_12m',
          land ? 'property_papers' : 'rental_deed',
          'audited_accounts',
        ]
      : [
          'nid_owner',
          'tin_certificate',
          'trade_licence',
          'bank_statement_12m',
          'utility_bill',
          'property_papers',
        ];
  return keys[index];
}

double _confidence(double? score) =>
    double.parse((score ?? 0).clamp(0, 1).toStringAsFixed(4));

Future<Uint8List> buildIntakePack(
  BundleDetailView detail,
  PaperRepository repo,
  List<ChecklistTemplate> templates, {
  String watermark = '',
}) async {
  final items = <Map<String, dynamic>>[];
  final pages = <Map<String, dynamic>>[];
  final details = <Map<String, dynamic>>[];
  final images = <Uint8List>[];
  final papers = <BundlePaperInput>[];
  var size = 0;
  for (final it in detail.items) {
    final scan = it.linkedScan;
    final refs = <int>[];
    final key = itemKey(
      it.item.title,
      it.item.expectedKind,
      detail.bundle.purpose,
      templates,
      scan?.kind == 'land',
    );
    items.add({
      'checklist_item': key,
      'expected_kind': key == 'property_papers' ? 'land' : it.item.expectedKind,
      'pages': refs,
      'status': scan == null ? 'missing' : 'done',
    });
    if (scan == null) continue;
    final paper = (await repo.loadPaper(scan.id))!;
    final files = paper.pages.isEmpty
        ? [(0, scan.imagePath)]
        : paper.pages
              .map((p) => (p.pageIndex, p.processedPath ?? p.imagePath))
              .toList();
    final bundleImages = <Uint8List>[];
    for (final (idx, path) in files) {
      var raw = await File(path).readAsBytes();
      if (raw.length < 3 || raw[0] != 255 || raw[1] != 216) {
        raw = img.encodeJpg(img.decodeImage(raw)!, quality: 96);
      }
      size += raw.length;
      if (size > 200 * 1024 * 1024 || images.length >= 100) {
        throw const FormatException('Bundle too large');
      }
      images.add(raw);
      bundleImages.add(raw);
      refs.add(images.length);
      final lines = paper.lines.where((l) => l.pageIndex == idx).toList();
      final mean = lines.isEmpty
          ? scan.ocrMeanConfidence
          : lines.fold<double>(0, (total, l) => total + l.confidence) /
                lines.length;
      pages.add({
        'ocr_lang': scan.language,
        'ocr_confidence': _confidence(mean),
        'uncertain_words': paper.checkWords
            .where((word) => word.line.pageIndex == idx)
            .length,
      });
      for (final field in paper.details) {
        final source = lines
            .where((l) => l.id == field.sourceLineId)
            .firstOrNull;
        if (source == null &&
            (files.length > 1 || field.sourceLineId != null)) {
          continue;
        }
        details.add({
          'key': field.detailKey,
          'value': field.value,
          'page': images.length,
          'confidence': _confidence(source?.confidence),
        });
      }
    }
    papers.add(
      BundlePaperInput(
        title: it.item.title,
        scanImages: bundleImages,
        englishLines: const [],
      ),
    );
  }
  final version = (await PackageInfo.fromPlatform()).version;
  final model = await const MethodChannel('app.rosid.rosid/security')
      .invokeMethod<String>('model');
  final pdf = await BundlePdfBuilder.buildOnePdf(
    bundleTitle: detail.bundle.title,
    papers: papers,
    watermarkText: watermark,
  );
  return packBytes(
    manifest: {
      'schema': 'loanassay.intake-pack/1',
      'created_at': DateTime.now().toUtc().toIso8601String(),
      'app': {'name': 'rosid', 'version': version},
      'device': {'model': model ?? 'Unknown'},
      'checklist': {'id': detail.bundle.purpose, 'version': 1},
      'items': items,
      'pages': pages,
      'key_details': details,
    },
    images: images,
    pdf: pdf.bytes,
  );
}
