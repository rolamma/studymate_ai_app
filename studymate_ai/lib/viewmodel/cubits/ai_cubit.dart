import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/services/ai_service.dart';
import '../../data/services/ocr_service.dart';

/// الحالات
abstract class AIState {}

class AIInitial extends AIState {}

class AILoading extends AIState {}

class AISuccess extends AIState {
  final String result;
  AISuccess(this.result);
}

class AIError extends AIState {
  final String message;
  AIError(this.message);
}

/// الكيوبت
class AICubit extends Cubit<AIState> {
  AICubit() : super(AIInitial());

  /// توليد من نص
  Future<void> generateFromText(String text, String level) async {
    emit(AILoading());
    try {
      final result = await AIService.generate(userMessage: text, level: level);
      emit(AISuccess(result));
    } catch (e) {
      emit(AIError(e.toString()));
    }
  }

  /// توليد من صورة
  Future<void> generateFromImage(File image, String level) async {
    emit(AILoading());
    try {
      final extractedText = await OCRService.extractTextFromImage(image);

      final result = await AIService.generate(
        userMessage: extractedText,
        level: level,
      );

      emit(AISuccess(result));
    } catch (e) {
      emit(AIError(e.toString()));
    }
  }
}
