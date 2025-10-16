import 'package:assessment/presentation/game/page/game_page.dart';
import 'package:assessment/presentation/home/page/home_page.dart';
import 'package:assessment/presentation/loadingPage/page/loading_page.dart';
import 'package:assessment/presentation/root_page.dart';
import 'package:assessment/presentation/vsPage/page/vs_page.dart';
import 'package:get/get.dart';
import 'middleware/auth_middleware.dart';
part "router_name.dart";

class RouteManager {
  static final _authMiddleware = AuthMiddleware();

  static AuthMiddleware get getauthMiddleware => _authMiddleware;

  static List<GetPage> get pages => [
    GetPage(
      name: RouterName.ROOT,
      page: () => RootPage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.HOME,
      page: () => HomePage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.PAGE2,
      page: () => LoadingPage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.VSPAGE,
      page: () => VsPage(),
      middlewares: [getauthMiddleware],
    ),
    GetPage(
      name: RouterName.GAME,
      page: () => GamePage(),
      middlewares: [getauthMiddleware],
    ),
  ];
}
