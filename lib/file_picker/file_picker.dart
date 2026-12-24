import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';

// the file picker is only relevant for web
// using package file_picker_web as a main dependency

String lastSavedNameTimePart = '';
int lastSavedIndex = 0;

class FilePicker {
  static void openFilePicker(
    void Function(PlatformFile)? onFileOpen /* = onDataDefault */,
  ) {
    Future<PlatformFile?> fileOrNull = FilePickerPlatform.instance.pickFile();

    fileOrNull.then((PlatformFile? platformFile) {
      if (platformFile == null) return;

      if (onFileOpen != null) {
        onFileOpen(platformFile);
      }
    });
    return;
  }

  static void saveFile(Uint8List dataToSave, String name) {
    DateTime now = DateTime.now();
    final String timeNamePart = DateFormat('yyyy_MMM_dd_H_m').format(now);

    final String mimeType = 'application/json';

    // String fileName = "${name.replaceAll(' ', '_')}_";
    // if (lastSavedNameTimePart == timeNamePart) {
    //   fileName = "${fileName}_${timeNamePart}_${++lastSavedIndex}";
    // } else {
    //   fileName = "${fileName}_$timeNamePart";
    //   lastSavedIndex = 0;
    //   lastSavedNameTimePart = timeNamePart;
    // }

    String fileName = "${name.replaceAll(' ', '_')}_$timeNamePart";
    FilePickerPlatform.instance.saveFile(
      fileName: fileName,
      bytes: dataToSave,
      mimeType: mimeType,
    );
  }
}
