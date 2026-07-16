export 'httpLogger/screens/http_logger_screen.dart';
//       icon: Icon(Icons.filter_list, color: Colors.black),
//       underline: Container(height: 0),
//       style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//       items: ["All", "Success", "Failed", "Slowest"]
//           .map((filter) => DropdownMenuItem(value: filter, child: Text(filter)))
//           .toList(),
//       onChanged: (value) {
//         setState(() {
//           _filter = value!;
//         });
//       },
//     );
//   }

//   Widget _buildSection(String title, Map<String, dynamic> data) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "$title:",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//               color: Colors.black87,
//             ),
//           ),
//           _buildDetail("Headers", jsonEncode(data['headers'] ?? {})),
//           _buildDetail(
//             title == "Request" ? "Payload" : "Response Body",
//             jsonEncode(data['body'] ?? {}),
//           ),
//           if (data.containsKey('duration'))
//             _buildDetail("Duration", "${data['duration']} ms"),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetail(String title, String value) {
//     String prettyJson;
//     try {
//       var decodedValue = json.decode(value);
//       if (decodedValue is String) {
//         decodedValue = json.decode(decodedValue);
//       }
//       prettyJson = const JsonEncoder.withIndent('  ').convert(decodedValue);
//     } catch (e) {
//       prettyJson = value;
//     }

//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "$title:",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(Icons.copy, color: Colors.blue),
//                 onPressed: () {
//                   _copyToClipboard(prettyJson);
//                 },
//               ),
//             ],
//           ),
//           SelectableText(
//             prettyJson,
//             style: TextStyle(fontSize: 14, color: Colors.black87),
//           ),
//           Divider(color: Colors.grey),
//         ],
//       ),
//     );
//   }

//   void _copyToClipboard(String text) {
//     Clipboard.setData(ClipboardData(text: text));
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Copied to clipboard!"),
//         duration: Duration(seconds: 1),
//       ),
//     );
//   }
// }
