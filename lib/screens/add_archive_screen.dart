import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../services/barcode_service.dart';

class AddArchiveScreen extends StatefulWidget {
  final String userCin;

  AddArchiveScreen({required this.userCin});

  @override
  _AddArchiveScreenState createState() => _AddArchiveScreenState();
}

class _AddArchiveScreenState extends State<AddArchiveScreen> {

  String type = '';
  String? barcode;

  // 🔥 compteur opération (يتزاد كل مرة)
  static int operationCounter = 1;

  // 🔥 توليد code: Arch260326-001
  String generateCode() {
    DateTime now = DateTime.now();

    String day = now.day.toString().padLeft(2, '0');
    String month = now.month.toString().padLeft(2, '0');
    String year = (now.year % 100).toString().padLeft(2, '0');

    String datePart = "$day$month$year";

    String opNumber =
        operationCounter.toString().padLeft(3, '0');

    operationCounter++;

    return "Arch$datePart-$opNumber";
  }

  Future<void> printTicket() async {
    if (barcode == null) return;

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text("MAZRAA ARCHIVE",
                  style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
              pw.Text("CIN: ${widget.userCin}"),
              pw.Text("Type: $type"),
              pw.Text("Date: ${DateTime.now().toString().split(' ')[0]}"),
              pw.SizedBox(height: 20),
              pw.Text("Code: $barcode"),
              pw.SizedBox(height: 20),
              pw.Text("-------------"),
            ],
          ),
        ),
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) => pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter Archive"),
        backgroundColor: Color(0xFF1B5E20),
      ),
      backgroundColor: Color(0xFFF4F7F5),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 10)
            ],
          ),
          child: Column(
            children: [

              // 🔹 Type archive
              TextField(
                decoration: InputDecoration(
                  labelText: "Type archive",
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => type = v,
              ),

              SizedBox(height: 20),

              // 🔹 Bouton créer
              ElevatedButton.icon(
                icon: Icon(Icons.qr_code),
                label: Text("Créer Code"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1B5E20),
                  minimumSize: Size(double.infinity, 55),
                ),
                onPressed: () {
                  setState(() {
                    barcode = generateCode();
                  });
                },
              ),

              SizedBox(height: 20),

              // 🔹 Affichage
              if (barcode != null) ...[
                Text(
                  barcode!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                BarcodeService.getBarcodeWidget(barcode!),

                SizedBox(height: 20),

                ElevatedButton.icon(
                  icon: Icon(Icons.print),
                  label: Text("Imprimer"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: Size(double.infinity, 55),
                  ),
                  onPressed: printTicket,
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}