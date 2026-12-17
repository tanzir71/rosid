import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:rosid/export/intake_pack.dart';
import 'package:rosid/export/bundle_export_service.dart';

void main() {
  test(
    'SME intake pack names, hashes, Bangla key details and missing checks',
    () async {
      final jpg = img.encodeJpg(img.Image(width: 80, height: 120));
      final pdf = await BundlePdfBuilder.buildOnePdf(
        bundleTitle: 'Sample',
        papers: [
          BundlePaperInput(
            title: 'Trade licence',
            scanImages: [jpg],
            englishLines: const [],
          ),
        ],
      );
      final bytes = await packBytes(
        manifest: {
          'schema': 'loanassay.intake-pack/1',
          'created_at': '2026-12-17T10:30:00Z',
          'app': {'name': 'rosid', 'version': '2'},
          'device': {'model': 'sample'},
          'checklist': {'id': 'bank_loan_sme', 'version': 1},
          'items': [
            {
              'checklist_item': 'trade_licence',
              'expected_kind': 'licence',
              'pages': [1],
              'status': 'done',
            },
            {
              'checklist_item': 'nid_owner',
              'expected_kind': 'id',
              'pages': <int>[],
              'status': 'missing',
            },
          ],
          'pages': <Map<String, dynamic>>[
            {'ocr_lang': 'bn', 'ocr_confidence': 0.93, 'uncertain_words': 1},
          ],
          'key_details': [
            {'key': 'name', 'value': 'নমুনা', 'page': 1, 'confidence': 0.92},
          ],
        },
        images: [jpg],
        pdf: pdf.bytes,
      );
      final zip = ZipDecoder().decodeBytes(bytes);
      expect(zip.files.map((f) => f.name), [
        'loan-pack.pdf',
        'pages/01.jpg',
        'manifest.json',
      ]);
      final manifest = jsonDecode(
        utf8.decode(zip.files.last.content),
      ) as Map<String, dynamic>;
      expect(manifest['pack_sha256'], hasLength(64));
      expect(
        (manifest['pages'] as List<dynamic>).first['sha256'],
        await sha256Hex(jpg),
      );
      expect(zip.files[1].content, jpg);
      expect((manifest['items'] as List<dynamic>).last['status'], 'missing');
      expect(
        (manifest['key_details'] as List<dynamic>).first['value'],
        'নমুনা',
      );
      final output = Platform.environment['ROSID_TEST_PACK'];
      if (output != null) await File(output).writeAsBytes(bytes);
    },
  );
}
