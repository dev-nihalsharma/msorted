import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/app.dart';
import 'package:msorted/authentication/cubit/token_cubit.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/msorted/cubits/bills_cubit.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/cubits/transactions_cubit.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await initLocalStorage();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => UserCubit(),
      ),
      BlocProvider(
        create: (context) => TokenCubit(),
      ),
      BlocProvider(create: (context) => OnGoingSavingsCubit()),
      BlocProvider(create: (context) => AllSavingsCubit()),
      BlocProvider(create: (context) => TransactionsCubit()),
      BlocProvider(create: (context) => BillsCubit()),
    ],
    child: const App(),
  ));
}
