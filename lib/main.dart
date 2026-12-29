import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:farm2fork_mobile/core/config/app_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:farm2fork_mobile/app/app.dart';
import 'package:farm2fork_mobile/app/bootstrap.dart';
import 'package:farm2fork_mobile/core/network/provider_retry.dart';

void main() async {
  if (kReleaseMode) AppConfig.validateForRelease();
  await bootstrap();
  runApp(const ProviderScope(retry: appRetry, child: Farm2ForkApp()));
}
