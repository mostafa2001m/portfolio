import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';

class ResumeViewer extends StatefulWidget {
  @override
  _ResumeViewerState createState() => _ResumeViewerState();
}

class _ResumeViewerState extends State<ResumeViewer> {
  late PdfController pdfController;

  @override
  void initState() {
    super.initState();
    pdfController = PdfController(
      document: PdfDocument.openAsset(AppAssets.resume),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          title: Text('My Resume'),
          actions: [
            IconButton(
              icon: Icon(Icons.download),
              onPressed: controller.downloadResume,
            ),
          ],
        ),
        body: PdfView(
          controller: pdfController,
        ),
      );
    });
  }
}
