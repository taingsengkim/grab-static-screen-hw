import 'package:flutter_test/flutter_test.dart';
import 'package:grab/features/home/presentation/screens/grab_home_screen.dart';
import 'package:grab/main.dart' as app;

void main() {
  testWidgets('Launches the Grab home screen', (tester) async {
    app.main();
    await tester.pump();

    expect(find.byType(GrabHomeScreen), findsOneWidget);
  });
}
