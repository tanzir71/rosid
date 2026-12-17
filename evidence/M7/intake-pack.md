# M7 follow-up · LoanAssay intake packs

Tested on Windows on 17 December 2026 for the LoanAssay v4.1 handover. This is a source change after Rosid 2.0.0.

The Bank loan and SME bank loan bundles offer **Export intake pack**. Use the case reference for the bundle title. Add an owner NID row for each additional owner. Rosid creates a local ZIP with a PDF, numbered JPEG pages and a versioned manifest. Page hashes and the sorted UTF-8 manifest hash let the receiving system check consistency. They do not authenticate the sender. The PDF watermark leaves the JPEG pages and manifest unchanged. Share only through a channel approved for the original documents.

## Local verification

- `tool/verify.ps1 -Emulator` exited successfully. Generation, format check, static analysis, 282 Flutter tests, the offline source audit and debug APK build passed.
- All six integration files passed on the headless `rosid_test` emulator with fixture capture. Search across 500 papers took 20 ms for Bangla and 7 ms for English. The capture test now waits for the word editor after an asynchronous route change. Its original assertions remain.
- The checklist test now expects six templates. The updated bundle golden includes the new SME template. The pack test checks the PDF and JPEG paths, page hash, Bangla detail, a missing NID and archive contents.
- For interoperability, set `ROSID_TEST_PACK` to a temporary ZIP path and run `flutter test test/library/intake_pack_test.dart`. The LoanAssay Python reader at [4f61349](https://github.com/tanzir71/loanassay/tree/4f61349) accepted the resulting ZIP, matched the trade licence, reported the missing NID and returned the Bangla name as a hint. LoanAssay's tests separately checked seven of eight matches and refusal of altered pages and manifests.
- No Internet permission was added. No physical device, receiving share target or signed release was tested for this source change.

## Startup measurement

The original debug launch timed out at 14,500 ms. The verifier marked its command successful because Android returned exit code zero. The timeout cannot verify the three-second target. After rebuilding the same debug target and starting a fresh headless `rosid_test` instance, three force-stop and `adb shell am start -W` cycles returned `ok` and `COLD`. Android reported 11,124 ms, 9,787 ms and 8,709 ms. The language picker displayed. All three timings exceeded 3,000 ms. Release startup for this change remains unmeasured.
