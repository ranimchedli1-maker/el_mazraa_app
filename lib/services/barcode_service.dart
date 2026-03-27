import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';

class BarcodeService {
  static String generateBarcode(String cin, String type) {
    return '$cin-${type}-${DateTime.now().millisecondsSinceEpoch}';
  }

  static Widget getBarcodeWidget(String code) {
    return BarcodeWidget(
      barcode: Barcode.code128(),
      data: code,
      width: 200,
      height: 80,
    );
  }
}