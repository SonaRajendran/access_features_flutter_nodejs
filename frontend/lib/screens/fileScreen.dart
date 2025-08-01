import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class FileScreen extends StatefulWidget {
  @override
  _FileScreenState createState() => _FileScreenState();
}

class _FileScreenState extends State<FileScreen> {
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
      // User cancelled the picker
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No PDF selected")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PDF File Viewer"),
        actions: [
          IconButton(icon: Icon(Icons.upload_file), onPressed: _pickPdf),
        ],
      ),
      body: _pickedPdf == null
          ? Center(
              child: ElevatedButton.icon(
                onPressed: _pickPdf,
                icon: Icon(Icons.picture_as_pdf),
                label: Text("Pick PDF File"),
              ),
            )
          : SfPdfViewer.file(_pickedPdf!),
    );
  }
}
