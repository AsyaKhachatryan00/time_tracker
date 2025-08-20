import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/utils/shared_prefs.dart';
import 'package:time_tracker/features/calendar/calendar_screen.dart';
import 'package:time_tracker/features/calendar/widgets/new_date.dart';
import 'package:time_tracker/features/home/home_screen.dart';
import 'package:time_tracker/features/main/main_screen.dart';
import 'package:time_tracker/features/premium/premium_screen.dart';
import 'package:time_tracker/features/settings/settings_screen.dart';
import 'package:time_tracker/features/splash/splash_screen.dart';
import 'package:time_tracker/models/calendar.dart';
import 'package:time_tracker/service_locator.dart';

class AppRoute {
  factory AppRoute() => AppRoute._internal();

  AppRoute._internal();
  final main = Get.nestedKey(0);
  final nested = Get.nestedKey(1);

  Bindings? initialBinding() {
    return BindingsBuilder(() {
      locator<SharedPrefs>();
    });
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteLink.splash:
        return pageRouteBuilder(page: SplashScreen());

      case RouteLink.main:
        return pageRouteBuilder(page: MainScreen());

      case RouteLink.newDate:
        {
          final Calendar? calendar = settings.arguments as Calendar?;
          return pageRouteBuilder(page: NewDate(calendar: calendar));
        }

      case RouteLink.premium:
        return pageRouteBuilder(page: PremiumScreen());

      case RouteLink.settings:
        return pageRouteBuilder(page: SettingsScreen());

      default:
        return pageRouteBuilder(
          page: Scaffold(body: Container(color: Colors.red)),
        );
    }
  }

  GetPageRoute pageRouteBuilder({
    required Widget page,
    RouteSettings? settings,
  }) => GetPageRoute(
    transitionDuration: Duration.zero,
    page: () => page,
    settings: settings,
  );

  Route? generateNestedRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteLink.home:
        return pageRouteBuilder(page: HomeScreen());

      case RouteLink.calendar:
        return pageRouteBuilder(page: CalendarScreen());
    }
    return null;
  }
}
