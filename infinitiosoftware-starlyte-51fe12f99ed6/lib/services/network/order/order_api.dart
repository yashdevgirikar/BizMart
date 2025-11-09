// \
// import 'dart:typed_data';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:http/http.dart' as http;

// import 'dart:io' as io; // for mobile/desktop
// import 'package:path_provider/path_provider.dart';
// import 'package:open_filex/open_filex.dart';
// import 'package:starlyte/services/network/base_api.dart';

// class OrderApi extends NetworkApi{

//   Future<void> downloadPdf(String url, String fileName, String token) async {
//     final response = await http.get(
//       Uri.parse(url),
//       headers: {"Authorization": "Bearer $token"},
//     );

//     if (response.statusCode == 200) {
//       Uint8List bytes = response.bodyBytes;

//       if (kIsWeb) {
//         // ✅ Web download
//         final blob = html.Blob([bytes]);
//         final urlBlob = html.Url.createObjectUrlFromBlob(blob);

//         final anchor = html.AnchorElement(href: urlBlob)
//           ..download = "$fileName.pdf"
//           ..click();

//         html.Url.revokeObjectUrl(urlBlob);
//       } else {
//         // ✅ Mobile/Desktop download
//         final dir = await getApplicationDocumentsDirectory();
//         final file = io.File("${dir.path}/$fileName.pdf");
//         await file.writeAsBytes(bytes);

//         await OpenFilex.open(file.path);
//       }
//     } else {
//       throw Exception("Failed to download: ${response.body}");
//     }
//   }
// }