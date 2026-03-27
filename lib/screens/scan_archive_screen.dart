import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanArchiveScreen extends StatefulWidget {
  @override
  _ScanArchiveScreenState createState() => _ScanArchiveScreenState();
}

class _ScanArchiveScreenState extends State<ScanArchiveScreen> {

  String emplacement = 'A';
  String zone = '1'; // 🔥 بدل classe
  String scannedCode = '';

  MobileScannerController controller = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Scanner Archive"),
        backgroundColor: Color(0xFF1B5E20),
      ),
      backgroundColor: Color(0xFFF1F3F4),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [

            // 🔹 Controls
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Column(
                children: [

                  // Emplacement
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Emplacement",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DropdownButton<String>(
                        value: emplacement,
                        items: List.generate(26, (i) {
                          String letter = String.fromCharCode(65 + i);
                          return DropdownMenuItem(
                            value: letter,
                            child: Text("Bloc $letter"), // 🔥 تحسين
                          );
                        }),
                        onChanged: (v) =>
                            setState(() => emplacement = v!),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Zone بدل Classe
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Zone",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DropdownButton<String>(
                        value: zone,
                        items: List.generate(10, (i) {
                          return DropdownMenuItem(
                            value: '${i + 1}',
                            child: Text('Zone ${i + 1}'),
                          );
                        }),
                        onChanged: (v) =>
                            setState(() => zone = v!),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔹 Scanner Box
            Expanded(
              child: Center(
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: Color(0xFF1B5E20), width: 3),
                  ),
                  child: MobileScanner(
                    controller: controller,
                    onDetect: (capture) {
                      final code =
                          capture.barcodes.first.rawValue ?? '';
                      if (code.isNotEmpty) {
                        setState(() => scannedCode = code);
                      }
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),

            // 🔹 Result
            if (scannedCode.isNotEmpty)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Code: $scannedCode",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

            SizedBox(height: 10),

            // 🔹 Save Button
            ElevatedButton.icon(
              icon: Icon(Icons.save),
              label: Text("Enregistrer"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 55),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "✔ Enregistré | Bloc $emplacement | Zone $zone",
                    ),
                  ),
                );
                setState(() => scannedCode = '');
              },
            )
          ],
        ),
      ),
    );
  }
}