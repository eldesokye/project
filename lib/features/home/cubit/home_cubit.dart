import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:project/core/resourses/app_assets.dart';

// --- States ---
abstract class AnalyticsState {}

class AnalyticsInitial extends AnalyticsState {}

class AnalyticsLoading extends AnalyticsState {}

class AnalyticsLoaded extends AnalyticsState {
  final List<Map<String, dynamic>> data;
  AnalyticsLoaded(this.data);
}

class AnalyticsError extends AnalyticsState {
  final String message;
  AnalyticsError(this.message);
}

class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit() : super(AnalyticsInitial());

  Future<void> fetchLiveAnalytics() async {
    emit(AnalyticsLoading());
    try {
      final url = Uri.parse('${AppAssets.apiRoute}analytics/sections');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonBody = json.decode(response.body);
        print(jsonBody);
        if (jsonBody['success'] == true) {
          final totalVisitors = jsonBody['data'];
          print(totalVisitors);
          emit(AnalyticsLoaded(totalVisitors));
        } else {
          emit(AnalyticsError("API returned success: false"));
        }
      } else {
        emit(AnalyticsError("Failed to load data: ${response.statusCode}"));
      }
    } catch (e) {
      emit(AnalyticsError("An error occurred: $e"));
    }
  }
}
