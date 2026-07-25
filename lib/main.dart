import 'package:cafenest_app/firebase_options.dart';
import 'package:cafenest_app/pages/cart/cart_page.dart';
import 'package:cafenest_app/pages/history/history_page.dart';
import 'package:cafenest_app/pages/home/home_page.dart';
import 'package:cafenest_app/pages/profile/profile_page.dart';
import 'package:cafenest_app/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cafenest_app/pages/checkout/checkout_page.dart';
import 'package:cafenest_app/pages/payment/payment_page.dart';
import 'package:cafenest_app/pages/product/product_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.primary,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const CafeNestApp());
}

class CafeNestApp extends StatelessWidget {
  const CafeNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cafe Nest',
      theme: AppTheme.lightTheme,

      builder: (context, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: AppColors.primary,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Colors.white,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
          child: child!,
        );
      },

      initialRoute: "/",

      routes: {
        "/": (_) => const HomePage(),
        "/product": (_) => const ProductPage(),
        "/cart": (_) => const CartPage(),
        "/checkout": (_) => const CheckoutPage(),
        "/payment": (_) => const PaymentPage(),
        "/history": (_) => const HistoryPage(),
        "/profile": (_) => const ProfilePage(),
      },
    );
  }
}
