// ignore_for_file: constant_identifier_names

import 'package:digital_readiness/features/sectinProperties/index.dart';
import 'package:digital_readiness/features/SectionIndicator/index.dart';
import 'package:digital_readiness/features/auth/register/index.dart';
import 'package:digital_readiness/features/chat_boot/index.dart';
import 'package:digital_readiness/features/home/index.dart';
import 'package:digital_readiness/features/sectionAnalyses/index.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../features/auth/login/index.dart';
import '../../features/splash/index.dart';

class AppRouting {
  static GetPage unknownRoute =
      GetPage(name: "/unknown", page: () => SizedBox());

  static GetPage initialRoute = GetPage(
    name: "/",
    page: () => SplashScreen(),
  );

  static List<GetPage> routes = [
    initialRoute,
    ...Pages.values.map((e) => e.page),
  ];
}

enum Pages {
  //Auth
  login,
  register,
  //
  home,
  chat_boot,
  properties,
  indicators,
  analysis,
  ;

  String get value => '/$name';

  GetPage get page => switch (this) {
        login => GetPage(
            name: value,
            page: () => LoginPage(),
          ),
        register => GetPage(
            name: value,
            page: () => RegisterPage(),
          ),
        home => GetPage(
            name: value,
            page: () => HomePage(),
          ),
        chat_boot => GetPage(
            name: value,
            page: () => ChatBotPage(),
          ),
        properties => GetPage(
            name: value,
            page: () => PropertiesPage(),
          ),
        indicators => GetPage(
            name: value,
            page: () => IndicatorPage(),
          ),
        analysis => GetPage(
            name: value,
            page: () => AnalysisPage(),
          ),
      };
}
