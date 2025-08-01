import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfFileScreen extends StatefulWidget {
  @override
  _PdfFileScreenState createState() => _PdfFileScreenState();
}

class _PdfFileScreenState extends State<PdfFileScreen> {
  File? _pickedPdf;

  Future<void> _pickPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _pickedPdf = File(result.files.single.path!);
      });
    } else {
      // User canceled
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PDF Picker + Viewer")),
      body: Center(
        child: _pickedPdf == null
            ? ElevatedButton(onPressed: _pickPdf, child: Text("Pick a PDF"))
            : SfPdfViewer.file(_pickedPdf!),
      ),
    );
  }
}
