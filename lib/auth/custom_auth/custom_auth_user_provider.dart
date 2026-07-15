import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class HDKHamburgueriaAuthUser {
  HDKHamburgueriaAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<HDKHamburgueriaAuthUser> hDKHamburgueriaAuthUserSubject =
    BehaviorSubject.seeded(HDKHamburgueriaAuthUser(loggedIn: false));
Stream<HDKHamburgueriaAuthUser> hDKHamburgueriaAuthUserStream() =>
    hDKHamburgueriaAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
