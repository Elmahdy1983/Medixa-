import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

void main() => runApp(const MedixaApp());

class MedixaApp extends StatelessWidget {
  const MedixaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medixa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          // حجم الخط في إعدادات الموبايل ما يكبّرش خطوط التطبيق
          // عن التصميم (أقصى تكبير 1.0)
          data: mq.copyWith(
            textScaler: mq.textScaler.clamp(
              minScaleFactor: 0.9,
              maxScaleFactor: 1.0,
            ),
          ),
          child: Directionality(
              textDirection: TextDirection.rtl, child: child!),
        );
      },
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}