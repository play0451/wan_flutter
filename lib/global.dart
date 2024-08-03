import 'package:flutter/cupertino.dart';

import 'generated/l10n.dart';

///全局导航key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey();

///获取S
S getS() => S.of(navigatorKey.currentState!.context);
