import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/alerts_cubit.dart';
import '../cubit/alerts_state.dart';
import 'widgets/alert_card.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AlertsCubit()..loadAlerts(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Alerts')),
        body: BlocBuilder<AlertsCubit, AlertsState>(
          builder: (context, state) {
            if (state is AlertsLoaded) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: state.alerts
                    .map((alert) => AlertCard(alert: alert))
                    .toList(),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
