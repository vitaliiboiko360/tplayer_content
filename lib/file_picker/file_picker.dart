import 'dart:typed_data';

import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';

// the file picker is only relevant for web
// using package file_picker_web as a main dependency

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
}
