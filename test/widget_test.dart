import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app/main.dart';

void main() {
  testWidgets('스플래시가 지나면 홈 화면이 나온다', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.textContaining('루비의 플러터 학습노트'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('단계별 학습 시작하기'), findsOneWidget);
  });
}
