import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

Future<MultipartFile> getDummyImage() async {

  final byteData = await rootBundle.load(
    'assets/salon_banner.jpg',
  );

  final tempDir = await getTemporaryDirectory();

  final file = File(
    '${tempDir.path}/salon_banner.jpg',
  );

  await file.writeAsBytes(
    byteData.buffer.asUint8List(),
  );

  return await MultipartFile.fromFile(
    file.path,
    filename: 'andi_mandi_shanti_agr_open_kiya.jpg',
  );
}