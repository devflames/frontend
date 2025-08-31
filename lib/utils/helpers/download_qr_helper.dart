import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

// import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pinksurfing/utils/helpers/snackbar_helper.dart';
import 'package:share_plus/share_plus.dart';

class DownloadQRHelper {
  static Future<void> downloadQRCode(String qrUrl) async {
    final status = await Permission.storage.request();
    print('Permission status: $status');

    // if (status.isGranted) {
    try {
      final base64Image = qrUrl;
      final Uint8List bytes = base64Decode(base64Image);

      // Create a temporary directory
      final tempDir = await getTemporaryDirectory();
      final tempPath = tempDir.path;

      // Define the file path
      final filePath = '$tempPath/qrcode.png';
      final file = File(filePath);

      // Write the image bytes to the file
      await file.writeAsBytes(bytes);

      // Save the image to the gallery
      // final result = await ImageGallerySaver.saveFile(filePath);

      // if (result['isSuccess'] == true) {
      //   SnackBarHelper.show('QR Code saved to gallery!');
      // } else {
      //   SnackBarHelper.show('Failed to save the QR Code!');
      // }
    } catch (e) {
      SnackBarHelper.show('Failed to save QR Code: $e');
    }
    // } else {
    //   SnackBarHelper.show('Permission denied');
    // }
  }

  static Future<void> shareQRCode(String qrUrl) async {
    // if (status.isGranted) {
    try {
      final base64Image = qrUrl;
      final Uint8List bytes = base64Decode(base64Image);

      // Create a temporary directory
      final tempDir = await getTemporaryDirectory();
      final tempPath = tempDir.path;

      // Define the file path
      final filePath = '$tempPath/qrcode.png';
      final file = File(filePath);

      // Write the image bytes to the file
      await file.writeAsBytes(bytes);

      // Save the image to the gallery
      await Share.shareXFiles([XFile(filePath)], text: 'Here is my QR code!');

      // if (result['isSuccess'] == true) {
      //   SnackBarHelper.show('QR Code saved to gallery!');
      // } else {
      //   SnackBarHelper.show('Failed to save the QR Code!');
      // }
    } catch (e) {
      SnackBarHelper.show('Failed to share QR Code: $e');
    }
    // } else {
    //   SnackBarHelper.show('Permission denied');
    // }
  }
}
