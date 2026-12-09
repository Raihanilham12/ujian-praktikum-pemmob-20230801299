import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pertemuan_10/constants.dart';
import 'package:pertemuan_10/l10n/app_localizations.dart';
import 'package:pertemuan_10/screens/home_screen.dart';


void main() {
  testWidgets('AppBar memuat NIM Ganjil dan tombol Add Book tampil',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('en'),
            supportedLocales: const [Locale('en'), Locale('id')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: HomeScreen(
              isDarkMode: false,
              onToggleTheme: () {},
              currentLocale: const Locale('en'),
              onChangeLanguage: (_) {},
            ),
          ),
        );

        await tester.pump();

        expect(
          find.text('${AppConstants.studentNim} - Book Catalog'),
          findsOneWidget,
        );
        expect(find.text('Add Book'), findsOneWidget);
        expect(find.byIcon(Icons.add), findsOneWidget);
      });
}
