import 'package:go_router/go_router.dart';

void customNavigate(context, String path, {Object? extra}) {
  GoRouter.of(context).push(path, extra: extra);
}

void coustomReplacementNavigate(context, String path) {
  GoRouter.of(context).pushReplacement(path);
}
