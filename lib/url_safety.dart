import 'dart:convert';
import 'package:http/http.dart' as http;

Future<bool> checkUrlSafety(String url) async {
  const apiKey = '';
  const clientId = 'm';

  final response = await http.post(
    Uri.parse(
        'https://safebrowsing.googleapis.com/v4/threatMatches:find?key=$apiKey'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      "client": {"clientId": clientId, "clientVersion": "1.0"},
      "threatInfo": {
        "threatTypes": ["MALWARE", "SOCIAL_ENGINEERING"],
        "platformTypes": ["ANY_PLATFORM"],
        "threatEntryTypes": ["URL"],
        "threatEntries": [
          {"url": url}
        ]
      }
    }),
  );

  return jsonDecode(response.body).isEmpty;
}
