import 'package:flutter/material.dart';

class AppNavigate {
  final BuildContext context;

  AppNavigate(this.context);

  void navigateWithPushAll(Widget destinationScreen,
      {dynamic data, Function(bool)? callback}) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => destinationScreen),
      (Route<dynamic> route) => false,
    ).then((value) => {
          if (callback != null && value is bool) {callback(value)}
        });
  }

  void navigateWidgetPush(Widget destinationScreen,
      {dynamic data, Function(bool)? callback}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => destinationScreen,
      ),
    ).then((value) => {
          if (callback != null && value is bool) {callback(value)}
        });
  }

  void navigateWithRoute(Route<dynamic> destinationRoute,
      {Function(bool)? callback}) {
    dynamic result = Navigator.push(context, destinationRoute);
    if (callback != null && result is bool) {
      callback(result);
    }
  }

  Future<void> navigateNameWithPush(String destinationRoute,
      {dynamic data, Function(bool)? callback}) async {
    dynamic result = await Navigator.pushNamed(
      context,
      destinationRoute,
      arguments: data,
    );
    if (callback != null && result is bool) {
      callback(result);
    }
  }

  void navigateAndDismissAll(Widget destinationScreen) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => destinationScreen),
      (Route<dynamic> route) => false,
    );
  }
}
