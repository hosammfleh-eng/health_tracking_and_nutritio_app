import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/views/forget_password.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/views/sign_in.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/views/sign_up.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/widgets/nav_bar_widget.dart';
import 'package:health_tracking_and_nutritio_app/features/on_bording/presentation/views/on_boarding_view.dart';
import 'package:health_tracking_and_nutritio_app/features/splash/presentation/splash_view.dart';

import '../../features/auth/presentation/auth_cubit/cubit/auth_cubit.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => SplashView()),
    GoRoute(
      path: "/on_boarding",
      builder: (context, state) => OnBoardingView(),
    ),
    GoRoute(
      path: "/forgetpassword",
      builder:
          (context, state) => BlocProvider(
            create: (context) => AuthCubit(),
            child: ForgetPassword(),
          ),
    ),
    GoRoute(path: "/NavBar", builder: (context, state) => const NavBarWidget()),

    GoRoute(
      path: "/signUp",
      builder:
          (context, state) => BlocProvider(
            create: (context) => AuthCubit(),
            child: const SignUp(),
          ),
    ),
    GoRoute(
      path: "/signIn",
      builder:
          (context, state) =>
              BlocProvider(create: (context) => AuthCubit(), child: SignIn()),
    ),
  ],
);
