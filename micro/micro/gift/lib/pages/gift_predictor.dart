import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';

class GiftPredictor {
  static Future<String> predictGift(int age, double cost, String occasion) async {
    try {
      // Get temporary directory to store Python files
      final directory = await getTemporaryDirectory();
      
      // Copy Python script and model from assets to temporary directory
      await _copyAssetToTemp('assets/ml_model/gift_predictor.py', directory);
      await _copyAssetToTemp('assets/ml_model/gift_predictor_model.joblib', directory);
      
      // Run Python script
      final result = await Process.run('python', [
        '${directory.path}/gift_predictor.py',
        age.toString(),
        cost.toString(),
        occasion,
      ]);

      if (result.exitCode == 0) {
        final prediction = jsonDecode(result.stdout);
        if (prediction['success']) {
          return prediction['message'];
        } else {
          throw Exception(prediction['error']);
        }
      } else {
        throw Exception('Failed to run prediction model');
      }
    } catch (e) {
      return 'Error: ${e.toString()}';
    }
  }

  static Future<void> _copyAssetToTemp(String assetPath, Directory tempDir) async {
    final byteData = await rootBundle.load(assetPath);
    final buffer = byteData.buffer;
    final fileName = assetPath.split('/').last;
    final tempFile = File('${tempDir.path}/$fileName');
    await tempFile.writeAsBytes(
        buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));
  }
} 