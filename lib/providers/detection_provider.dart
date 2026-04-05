import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/disease_detection_result.dart';
import '../models/gallery_item.dart';
import '../services/ai_service.dart';
import '../services/firestore_service.dart';
import '../utils/constants.dart';

class DetectionProvider extends ChangeNotifier {
  final AiService _aiService = AiService();
  final FirestoreService _firestoreService = FirestoreService();
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;
  XFile? _selectedImage;
  DiseaseDetectionResult? _latestResult;
  String? _errorMessage;
  final List<DiseaseDetectionResult> _recentResults = [];

  bool get isLoading => _isLoading;
  XFile? get selectedImage => _selectedImage;
  DiseaseDetectionResult? get latestResult => _latestResult;
  String? get errorMessage => _errorMessage;
  List<DiseaseDetectionResult> get recentResults =>
      List.unmodifiable(_recentResults);

  Future<void> pickFromCamera() async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (image != null) {
      _selectedImage = image;
      notifyListeners();
    }
  }

  Future<void> pickFromGallery() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image != null) {
      _selectedImage = image;
      notifyListeners();
    }
  }

  Future<void> analyzeImage({String endpoint = ''}) async {
    if (_selectedImage == null) {
      _errorMessage = 'Select an image first';
      notifyListeners();
      return;
    }

    _setLoading(true);
    try {
      final result = await _aiService.detectDisease(
        imageFile: File(_selectedImage!.path),
        endpoint: endpoint.isEmpty
            ? AppConstants.aiDetectionEndpoint
            : endpoint,
      );
      _latestResult = result;
      _recentResults.insert(0, result);
      await _firestoreService.addDetection(result);
      await _firestoreService.addGalleryItem(
        GalleryItem(path: _selectedImage!.path, timestamp: DateTime.now()),
      );
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _setLoading(false);
    }
  }

  void loadRecentHistory() {
    if (_recentResults.isEmpty) {
      _recentResults.addAll([
        DiseaseDetectionResult(
          diseaseName: 'Healthy Leaf',
          severityLevel: 'Healthy',
          recommendation: 'No spray required',
          confidence: 0.98,
          timestamp: DateTime.now().subtract(const Duration(hours: 3)),
          imagePath: '',
        ),
        DiseaseDetectionResult(
          diseaseName: 'Powdery Mildew',
          severityLevel: 'Moderate',
          recommendation: 'Targeted spray advised',
          confidence: 0.81,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          imagePath: '',
        ),
      ]);
    }
    notifyListeners();
  }

  Future<void> clearSelection() async {
    _selectedImage = null;
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> get historyStream =>
      _firestoreService.detectionStream();
}
