// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Wan flutter`
  String get appName {
    return Intl.message(
      'Wan flutter',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Hotspot`
  String get hotspot {
    return Intl.message(
      'Hotspot',
      name: 'hotspot',
      desc: '',
      args: [],
    );
  }

  /// `Scheme`
  String get scheme {
    return Intl.message(
      'Scheme',
      name: 'scheme',
      desc: '',
      args: [],
    );
  }

  /// `Loading`
  String get loading {
    return Intl.message(
      'Loading',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `Top up`
  String get topUp {
    return Intl.message(
      'Top up',
      name: 'topUp',
      desc: '',
      args: [],
    );
  }

  /// `Collect success`
  String get collectSuccess {
    return Intl.message(
      'Collect success',
      name: 'collectSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Collect failed`
  String get collectFailed {
    return Intl.message(
      'Collect failed',
      name: 'collectFailed',
      desc: '',
      args: [],
    );
  }

  /// `Uncollect success`
  String get uncollectSuccess {
    return Intl.message(
      'Uncollect success',
      name: 'uncollectSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Uncollect failed`
  String get uncollectFailed {
    return Intl.message(
      'Uncollect failed',
      name: 'uncollectFailed',
      desc: '',
      args: [],
    );
  }

  /// `Please login`
  String get pleaseLogin {
    return Intl.message(
      'Please login',
      name: 'pleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Hot search`
  String get hotSearch {
    return Intl.message(
      'Hot search',
      name: 'hotSearch',
      desc: '',
      args: [],
    );
  }

  /// `Friend site`
  String get friendSite {
    return Intl.message(
      'Friend site',
      name: 'friendSite',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get comeToSearch {
    return Intl.message(
      'Search',
      name: 'comeToSearch',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Search histories`
  String get searchHistories {
    return Intl.message(
      'Search histories',
      name: 'searchHistories',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message(
      'Clear',
      name: 'clear',
      desc: '',
      args: [],
    );
  }

  /// `Click login`
  String get clickLogin {
    return Intl.message(
      'Click login',
      name: 'clickLogin',
      desc: '',
      args: [],
    );
  }

  /// `My collection`
  String get myCollection {
    return Intl.message(
      'My collection',
      name: 'myCollection',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get logOut {
    return Intl.message(
      'Log out',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get userName {
    return Intl.message(
      'Username',
      name: 'userName',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a username with at least 6 digits`
  String get userNameError {
    return Intl.message(
      'Please enter a username with at least 6 digits',
      name: 'userNameError',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a password of at least 6 digits`
  String get passwordError {
    return Intl.message(
      'Please enter a password of at least 6 digits',
      name: 'passwordError',
      desc: '',
      args: [],
    );
  }

  /// `Login failed,please retry`
  String get loginFailed {
    return Intl.message(
      'Login failed,please retry',
      name: 'loginFailed',
      desc: '',
      args: [],
    );
  }

  /// `Login success`
  String get loginSuccess {
    return Intl.message(
      'Login success',
      name: 'loginSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Whether to log out?`
  String get logoutHint {
    return Intl.message(
      'Whether to log out?',
      name: 'logoutHint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Hint`
  String get hint {
    return Intl.message(
      'Hint',
      name: 'hint',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get hasError {
    return Intl.message(
      'Something went wrong',
      name: 'hasError',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Open in browser`
  String get openInBrowser {
    return Intl.message(
      'Open in browser',
      name: 'openInBrowser',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get refresh {
    return Intl.message(
      'Refresh',
      name: 'refresh',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
