import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';
import 'package:http/http.dart' as http;

const _account = String.fromEnvironment('CF_ACCOUNT_ID');
const _token = String.fromEnvironment('CF_TOKEN');

Future<Uint8List> redesign(Uint8List photo, String prompt) async {
  if (_account.isEmpty || _token.isEmpty) {
    throw 'API keys missing. Run the app with keys.json.';
  }
  // Keep the photo's shape: long side 1024, sides divisible by 16
  final image = await (await instantiateImageCodec(photo)).getNextFrame();
  final w = image.image.width, h = image.image.height;
  final scale = 1024 / (w > h ? w : h);
  String side(int v) => ((v * scale / 16).round() * 16).toString();

  final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://api.cloudflare.com/client/v4/accounts/$_account'
          '/ai/run/@cf/black-forest-labs/flux-2-klein-4b'))
    ..headers['Authorization'] = 'Bearer $_token'
    ..fields.addAll({'prompt': prompt, 'width': side(w), 'height': side(h)})
    ..files.add(http.MultipartFile.fromBytes('input_image_0', photo,
        filename: 'room.jpg'));

  final response = await http.Response.fromStream(
          await request.send().timeout(const Duration(seconds: 90)))
      .timeout(const Duration(seconds: 90));
  if (response.statusCode == 429) throw 'Limit reached. Try again later.';
  if (response.statusCode != 200) {
    throw 'API error ${response.statusCode}: ${response.body}';
  }
  final data = jsonDecode(response.body)['result']?['image'];
  if (data == null) throw 'The API returned no image.';
  return base64Decode(data);
}
