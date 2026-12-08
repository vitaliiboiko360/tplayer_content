import 'dart:typed_data';

import 'package:file_picker_web/file_picker_web.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';

// the file picker is only relevant for web
// using package file_picker_web as a main dependency

class FilePicker {
  static void openFilePicker(
    void Function(Uint8List)? onData /* = onDataDefault */,
  ) {
    Future<PlatformFile?> fileOrNull = FilePickerPlatform.instance.pickFile();

    fileOrNull.then((PlatformFile? platformFile) {
      if (platformFile == null) return;

      if (onData != null) {
        platformFile.readAsBytes().then((Uint8List data) {
          onData.call(data);
        });
      }
    });
    return;
  }
}
