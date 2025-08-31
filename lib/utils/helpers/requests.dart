import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

Future<String> apiRequest({
  required String url,
  required bool isPost,
  Map<String, dynamic>? body,
  Map<String, String>? headers,
}) async {
  log("url :: $url");
  log("headers :: $headers");
  log("body :: ${jsonEncode(body)}");
  try {
    if (isPost) {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body == null ? json.encode({}) : json.encode(body),
      );
      log("response :: ${response.body.toString()}");
      return response.body;
    } else {
      final response = await http.get(Uri.parse(url), headers: headers);
      log("response :: ${response.body.toString()}");
      return response.body;
    }
  } catch (e) {
    log("Error in request :: $e");
    return e.toString();
  }
}
