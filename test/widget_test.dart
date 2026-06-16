import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:whatsapp_clone/app.dart';
import 'package:whatsapp_clone/providers/app_provider.dart';

void main() {
  testWidgets('WhatsApp clone smoke test', (WidgetTester tester) async {
    // بناء التطبيق وتمرير الـ Provider له ليتمكن من العمل داخل الفحص
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AppProvider()),
        ],
        child: const WhatsAppCloneApp(),
      ),
    );

    // التأكد من أن كلمة WhatsApp تظهر في الواجهة بنجاح
    expect(find.text('WhatsApp'), findsOneWidget);
  });
}