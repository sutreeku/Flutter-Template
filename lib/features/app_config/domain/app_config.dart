import 'package:equatable/equatable.dart';

class AppRemoteConfig extends Equatable {
  const AppRemoteConfig({
    required this.minAppVersion,
    required this.isServiceAvailable,
    this.storeUrl,
    this.maintenanceMessage,
  });

  final String minAppVersion;
  final bool isServiceAvailable;
  final String? storeUrl;
  final String? maintenanceMessage;

  @override
  List<Object?> get props => [
        minAppVersion,
        isServiceAvailable,
        storeUrl,
        maintenanceMessage,
      ];
}

enum AppGateStatus {
  loading,
  ready,
  forceUpdate,
  maintenance,
  error,
}

class AppGateState extends Equatable {
  const AppGateState({
    required this.status,
    this.config,
    this.currentVersion,
    this.errorMessage,
  });

  const AppGateState.loading()
      : this(status: AppGateStatus.loading);

  final AppGateStatus status;
  final AppRemoteConfig? config;
  final String? currentVersion;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, config, currentVersion, errorMessage];
}
