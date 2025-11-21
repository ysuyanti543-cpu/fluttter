import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Import file lokal
import 'blocs/order_cubit.dart';
import 'pages/order_summary_page.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => OrderCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),

      home: const OrderSummaryPage(),

      routes: {
        '/summary': (context) => const OrderSummaryPage(),
      },
    );
  }
}
