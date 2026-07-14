class RouterPathConst {
  ///Singleton repository
  static final RouterPathConst _instance = RouterPathConst._internal();

  factory RouterPathConst() {
    return _instance;
  }

  RouterPathConst._internal();

  static const String rootLandRoute = '/';
  static const String homePageRoute = '/homePageRoute';

  /// ----- Todo! add Screens Router Path ------

  static const String riderHomeBottomNavBarScreen =
      '/riderHomeBottomNavBarScreenRoute';

  static const String adminHomeBottomNavBarScreen =
      '/adminHomeBottomNavBarScreenRoute';

  static const String shopHomeBottomNavBarScreen =
      '/shopHomeBottomNavBarScreenRoute';

  static const String customerHomeBottomNavBarScreen =
      '/customerHomeBottomNavBarScreenRoute';

  static const String customerDetailsTabBarScreen =
      '/customerDetailsTabBarScreen';
}
