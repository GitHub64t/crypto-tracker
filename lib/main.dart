import 'package:crypto_tracker/bloc/crypto_bloc.dart';
import 'package:crypto_tracker/bloc/crypto_event.dart';
import 'package:crypto_tracker/screens/splash_screen.dart';
import 'package:crypto_tracker/service/cryptoApi_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    const MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
       providers: [
        RepositoryProvider<CryptoRepository>(
          create: (context) => CryptoRepository(),
        ),
        BlocProvider<CryptoBloc>(
          create: (context) => CryptoBloc(
            context.read<CryptoRepository>(), 
          )..add(FetchCryptoData()),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
        textTheme:const TextTheme(
        bodyLarge: TextStyle(decoration: TextDecoration.none),
        bodyMedium: TextStyle(decoration: TextDecoration.none),
        bodySmall: TextStyle(decoration: TextDecoration.none),
      ),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,  
        ),
          home:SplashScreen(),   
      ),
    );
  }
}
