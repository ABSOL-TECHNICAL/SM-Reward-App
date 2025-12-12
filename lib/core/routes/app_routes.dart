enum AppRoutes {
  root,
  login,
  home,
  navigation,
  feedback,
  buyagain,
  reports,
  support,
  soa,
  account,
 
  placeorder,
  recentorders,
  pendingorders,
  paybills,
  newpartnumbers,
}
 
extension AppRouteExtension on AppRoutes {
  static const appRoutes = {
    AppRoutes.root: "/",
    AppRoutes.login: "/login",
     AppRoutes.navigation: "/BottomScreen",
    AppRoutes.home: "/home",
    AppRoutes.feedback: "/feedback",
    AppRoutes.buyagain: "/buy_again",
    AppRoutes.reports: "/reports",
    AppRoutes.support: "/support",
    AppRoutes.soa: "/soa",
    AppRoutes.account: "/account",
 
    AppRoutes.placeorder: "/place_order",
    AppRoutes.recentorders: "/recent_orders",
    AppRoutes.pendingorders: "/pending_orders",
    AppRoutes.paybills: "/pay_bills",
    AppRoutes.newpartnumbers: "/new_part_numbers",
  };
 
  String get toName => appRoutes[this]!;
}