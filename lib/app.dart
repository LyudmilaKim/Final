import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'core/constants.dart';
import 'core/deep_link_parser.dart';
import 'core/routes.dart';
import 'providers/theme_provider.dart';

class SweetBoxApp extends StatefulWidget {
  const SweetBoxApp({super.key});

  @override
  State<SweetBoxApp> createState() => _SweetBoxAppState();
}

class _SweetBoxAppState extends State<SweetBoxApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  @override
  void initState() {
    super.initState();
    _linkSubscription = _appLinks.uriLinkStream.listen(
      _openDeepLink,
      onError: (Object _) {},
    );
  }

  void _openDeepLink(Uri uri) {
    final id = DeepLinkParser.productId(uri);
    if (id == null) return;

    void push() =>
        _navigatorKey.currentState?.pushNamed(AppRoutes.details, arguments: id);

    if (_navigatorKey.currentState != null) {
      push();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => push());
    }
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeProvider>().themeMode;

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}