import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:pinksurfing/utils/constants/color_const.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

late double ht;
late double wd;
late SharedPreferences prefs;
late bool isOnboard;
late String? fcmToken;

Future<void> getOnboard() async {
  isOnboard = prefs.getBool("onboard") ?? true;
}

Future<void> updateOnboard() async {
  await prefs.setBool("onboard", false);
}

const double defaultPadding = 10;

const String fontFamily = 'Poppins';

extension SizedBoxPadding on num {
  SizedBox get h10 => SizedBox(height: defaultPadding * toDouble());
  SizedBox get w10 => SizedBox(width: defaultPadding * toDouble());
  double get m10 => defaultPadding * toDouble();
}

void snakBar(String message, BuildContext context) {
  print('snackbar message: $message');
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    duration: const Duration(seconds: 2),
    elevation: 3,
    content: Text(
      message,
      // style: TextStyle(fontFamily: 'Montserrat', fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
    ),
    // backgroundColor: Color.fromARGB(255, 171, 255, 138),
  ));
}

const MaterialStateProperty<OutlinedBorder> buttonBorder =
    MaterialStatePropertyAll(
  RoundedRectangleBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(10),
    ),
  ),
);

Widget getImage({
  required String name,
  double? height,
  double? width,
  required String type,
  double? scale,
  BoxFit? fit,
}) {
  return Image.asset(
    type == "1"
        ? "assets/images/$name.webp"
        : type == "2"
            ? "assets/images/$name.png"
            : "assets/images/$name.jpg",
    scale: scale,
    fit: fit,
    height: height,
    width: width,
  );
}

nextPageReplace(BuildContext context, Widget page) {
  return Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (ctx) => page),
  );
}

nextPageRoute(BuildContext context, Widget page) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (ctx) => page),
  );
}

Widget stackImage(String name, String type, double scale,
    [double bgScale = 1]) {
  return Stack(
    alignment: Alignment.center,
    children: [
      getImage(name: "img_message_send_back", type: "2", scale: bgScale),
      getImage(name: name, type: type, scale: scale),
    ],
  );
}

pushRoute(BuildContext context, String route, {Object? arguments}) {
  Navigator.of(context).pushNamed(route, arguments: arguments);
}

void pushReplacementRoute(BuildContext context, String route,
    {Object? arguments}) {
  Navigator.of(context).pushNamedAndRemoveUntil(
    route,
    (Route<dynamic> route) => false,
    arguments: arguments,
  );
}

Future<String> selectDate(BuildContext context) async {
  final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 19 * 365)),
      initialDatePickerMode: DatePickerMode.day,
      firstDate: DateTime(1900),
      lastDate: DateTime(DateTime.now().year - 18));
  if (picked != null) {
    return DateFormat("dd MMM, yyyy").format(picked);
  }
  return "Not Selected";
}

Future<void> launchBrowser(String urlString) async {
  if (!await launchUrl(
    Uri.parse(urlString),
    mode: LaunchMode.externalApplication,
  )) {
    // showSnackbar(message: "Can't Load the URL");
  }
}

Future<File?> imageCropper(XFile? image) async {
  var cropper = (await ImageCropper().cropImage(
    sourcePath: image!.path,
    // aspectRatioPresets: [
    //   CropAspectRatioPreset.square,
    //   CropAspectRatioPreset.ratio3x2,
    //   CropAspectRatioPreset.original,
    //   CropAspectRatioPreset.ratio4x3,
    //   CropAspectRatioPreset.ratio16x9,
    //   CropAspectRatioPreset.ratio7x5
    // ],
    uiSettings: [
      AndroidUiSettings(
        activeControlsWidgetColor: Colors.indigo,
        toolbarTitle: 'Cropper',
        toolbarColor: primaryColor,
        toolbarWidgetColor: whiteColor,
        initAspectRatio: CropAspectRatioPreset.original,
        lockAspectRatio: false,
        cropFrameColor: primaryColor,
        cropGridColor: primaryColor,
        showCropGrid: false,
      ),
    ],
  ));

  if (cropper != null) {
    return File(cropper.path);
  }
  return null;
}
