
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/services/api_service.dart';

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
  final ApiService _apiService = ApiService();

  AnalyticsCubit() : super(AnalyticsInitial());

  Future<void> fetchLiveAnalytics() async {
    emit(AnalyticsLoading());
    try {
      // Fetch section analytics for the GridView
      // The Home Screen expects a List of Maps for the CustomHomeCards
      // Based on previous code: data[0][compList[index]]
      // It seems it expects a List containing a single map? Or multiple maps?
      // "result: data[0][compList[index]]" implies data is List<Map> and it uses the first element.
      
      // Let's get live analytics which typically offers summary data
      final liveData = await _apiService.getLiveAnalytics(); 
      // Expected from backend /live: {total_visitors: X, current_occupancy: Y, ...}
      
      // To match the existing UI structure which accesses data[0]['total_visitors']
      final formattedData = [liveData];

      emit(AnalyticsLoaded(formattedData));
      
    } catch (e) {
      emit(AnalyticsError("Error fetching analytics: $e"));
    }
  }
}
