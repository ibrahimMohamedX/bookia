import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class NavigationData {
  static Future<T?> pushTo<T>(
    BuildContext context,
    String route, [
    Object? params,
  ]) {
    return context.push(route, extra: params);
  }

  static void pushWithReplasment(
    BuildContext context,
    String route, [
    Object? params,
  ]) {
    return context.pushReplacement(route, extra: params);
  }

  static void pushAndRemoveUntil(
    BuildContext context,
    String route, [
    Object? params,
  ]) {
    return context.go(route, extra: params);
  }

  static void pop(BuildContext context) {
    return context.pop();
  }
}
