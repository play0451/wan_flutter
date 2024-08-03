import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/global.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/pages/home/home_page.dart';
import 'package:wan_flutter/pages/hospot/hotspot_page.dart';
import 'package:wan_flutter/pages/shceme/scheme_page.dart';
import 'package:wan_flutter/utils/funcs.dart';
import 'package:wan_flutter/view_model/common_view_model.dart';

part 'main_page.g.dart';

///主页底部条索引
@riverpod
class MainPageBottomBarIndex extends _$MainPageBottomBarIndex {
  int _index = 0;

  @override
  int build() {
    return _index;
  }

  ///更新索引
  void updateIndex(int index) {
    _index = index;
    ref.invalidateSelf();
  }
}

///主页
class MainPage extends ConsumerStatefulWidget {
  const MainPage({super.key});

  @override
  ConsumerState createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  ///底部导航条目
  final List<BottomNavigationBarItem> _navItems = [
    BottomNavigationBarItem(icon: const Icon(Icons.home), label: getS().home),
    BottomNavigationBarItem(
        icon: const Icon(Icons.hot_tub), label: getS().hotspot),
    BottomNavigationBarItem(
        icon: const Icon(Icons.schema), label: getS().scheme),
  ];

  ///PageView控制器
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      //appBar
      appBar: _getAppBar(),
      //pageView
      body: SafeArea(
        child: _getPageView(),
      ),
      //drawer
      drawer: _getDrawer(context),
      //导航条
      bottomNavigationBar: _getBottomNavigationBar(),
    );
  }

  ///AppBar
  PreferredSizeWidget _getAppBar() {
    return AppBar(
      titleSpacing: 0.0,
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () {
          _scaffoldKey.currentState?.openDrawer();
        },
      ),
      title: GestureDetector(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.only(right: 40.w),
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          height: 28.h,
          decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(90.r)),
          child: Row(
            children: [
              Icon(
                Icons.search,
                size: 18.r,
                color: Colors.grey[700],
              ),
              Text(
                getS().comeToSearch,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.grey[700]),
              )
            ],
          ),
        ),
        onTap: () => gotoSearch(context),
      ),
    );
  }

  ///Drawer
  Widget _getDrawer(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.65,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  height: 100.h,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _getDrawerAvatar(),
                      SizedBox(
                        width: 10.w,
                      ),
                      _getDrawerNameText(context),
                    ],
                  ),
                ),
                onTap: () => _gotoLogin(context),
              ),
              const Divider(),
              Column(
                children: [
                  _getDrawerItem(context, getS().myCollection,
                      Icons.collections, () => _gotoCollection(context)),
                  const Divider(),
                  _getDrawerItem(context, "实验室", Icons.developer_board,
                      () => context.goNamed("lab")),
                  const Divider(),
                  _getDrawerItem(context, getS().about, Icons.eco,
                      () => _onAbout(context)),
                  _getLogoutBtn(context),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  ///获取drawer用户名文本
  Widget _getDrawerNameText(BuildContext context) {
    return Expanded(child: Consumer(
      builder: (ctx, ref, _) {
        AsyncValue<LoginInfo?> value = ref.watch(loginInfoViewModelProvider);
        LoginInfo? info = value.valueOrNull;
        String name = info?.username ?? getS().clickLogin;
        return Text(
          name,
          maxLines: 3,
          overflow: TextOverflow.fade,
          style: Theme.of(context).textTheme.bodyLarge,
        );
      },
    ));
  }

  ///获取drawer头像
  Widget _getDrawerAvatar() {
    return SizedBox.square(
      dimension: 60.r,
      child: CircleAvatar(
        backgroundImage: NetworkImage(Urls.randomImg()),
      ),
    );
  }

  ///前往登录
  void _gotoLogin(BuildContext context) {
    AsyncValue<LoginInfo?> value = ref.read(loginInfoViewModelProvider);
    if (value.valueOrNull == null) {
      gotoLogin(context);
    }
  }

  ///获取drawer条目
  Widget _getDrawerItem(BuildContext context, String title, IconData icon,
      void Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.r),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18.r,
            ),
            SizedBox(
              width: 5.w,
            ),
            Expanded(
                child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )),
            SizedBox(
              width: 5.w,
            ),
            Icon(
              Icons.chevron_right,
              size: 18.r,
            ),
          ],
        ),
      ),
    );
  }

  ///返回登出按钮
  Widget _getLogoutBtn(BuildContext context) {
    return Consumer(builder: (ctx, ref, _) {
      AsyncValue<LoginInfo?> value = ref.watch(loginInfoViewModelProvider);
      if (value.valueOrNull == null) {
        return const SizedBox();
      }
      return Column(
        children: [
          const Divider(),
          OutlinedButton(
              onPressed: () => _logOut(context), child: Text(getS().logOut)),
        ],
      );
    });
  }

  ///登出
  void _logOut(BuildContext context) async {
    bool? result = await showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: Text(getS().hint),
            content: Text(getS().logoutHint),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(getS().cancel)),
              TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(getS().confirm)),
            ],
          );
        });
    if (result == null || !result) {
      return;
    }
    ref.read(loginOutViewModelProvider.notifier).loginOut();
  }

  ///前往收藏
  void _gotoCollection(BuildContext context) {
    if (ref.read(loginInfoViewModelProvider).valueOrNull == null) {
      showToast(getS().pleaseLogin);
    }
    context.goNamed("collection");
  }

  ///关于
  void _onAbout(BuildContext context) {
    showAboutDialog(context: context, applicationName: "Wan Flutter");
  }

  ///PageView
  Widget _getPageView() {
    return PageView(
      controller: _pageController,
      onPageChanged: (page) {
        ref.read(mainPageBottomBarIndexProvider.notifier).updateIndex(page);
      },
      children: const [HomePage(), HotspotPage(), SchemePage()],
    );
  }

  ///底部导航条
  Widget _getBottomNavigationBar() {
    return Consumer(
      builder: (ctx, ref, _) {
        //监听索引
        int index = ref.watch(mainPageBottomBarIndexProvider);
        return BottomNavigationBar(
          items: _navItems,
          currentIndex: index,
          onTap: (i) {
            //更新索引
            ref.watch(mainPageBottomBarIndexProvider.notifier).updateIndex(i);
            //PageView跳转
            _pageController.jumpToPage(i);
          },
        );
      },
    );
  }
}
