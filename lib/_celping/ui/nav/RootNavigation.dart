import 'package:flutter/material.dart';

// GlobalKey를 사용하여 Navigator에 접근할 수 있는 참조 생성
final GlobalKey<NavigatorState> navigationKey = GlobalKey<NavigatorState>();

// 특정 경로로 이동하는 함수
void navigate(String routeName, {Object? arguments}) {
  // navigationKey를 사용하여 NavigatorState에 접근
  navigationKey.currentState?.pushNamed(routeName, arguments: arguments);
}

// 이전 화면으로 돌아가는 함수
void navigateGoBack() {
  // navigationKey를 사용하여 NavigatorState에서 뒤로 가기 호출
  if (navigationKey.currentState?.canPop() ?? false) {
    navigationKey.currentState?.pop();
  }
}
