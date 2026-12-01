import 'package:flutter/foundation.dart';

class AppUser {
  final String id;
  final String name;
  int price; // سعر استقبال رسالة منه بالعملات (0 = مجاني)
  AppUser(this.id, this.name, {this.price = 0});
}

class Msg {
  final String text;
  final bool mine;
  final int paid;
  final DateTime at;
  Msg(this.text, {required this.mine, this.paid = 0}) : at = DateTime.now();
}

class Room {
  final String title;
  final String host;
  final int listeners;
  final int level;
  const Room(this.title, this.host, this.listeners, this.level);
}

/// حالة التطبيق (بيانات تجريبية محلية).
/// في النسخة الحقيقية: كل منطق الدفع يكون على الخادم وليس في التطبيق.
class Store extends ChangeNotifier {
  static final Store i = Store._();
  Store._();

  static const feePercent = 20; // عمولة التطبيق

  final AppUser me = AppUser('me', 'أنا', price: 0);
  int coins = 500;
  int earned = 0;

  final List<AppUser> users = [
    AppUser('u1', 'سعد', price: 50),
    AppUser('u2', 'زليخة', price: 100),
    AppUser('u3', 'أمون', price: 0),
    AppUser('u4', 'ZeroOne', price: 30),
  ];

  final List<Room> rooms = const [
    Room('مرحباً بالمستخدمين الجدد', 'تيمو', 6, 11),
    Room('كاريه شارع الهرم', 'الدلوعة', 39, 9),
    Room('مملكة زليخة', 'زليخة', 12, 10),
    Room('مملكة أمون', 'أمون', 24, 10),
  ];

  final Map<String, List<Msg>> _chats = {};

  List<Msg> chatWith(String id) => _chats[id] ?? [];

  /// يرجع رسالة خطأ أو null عند النجاح.
  String? send(AppUser to, String text) {
    text = text.trim();
    if (text.isEmpty) return 'اكتب رسالة أولاً';
    if (to.price > coins) return 'رصيدك غير كافٍ، تحتاج ${to.price} عملة';
    coins -= to.price;
    (_chats[to.id] ??= []).add(Msg(text, mine: true, paid: to.price));
    notifyListeners();
    return null;
  }

  void setMyPrice(int p) {
    me.price = p;
    notifyListeners();
  }

  void topUp(int n) {
    coins += n;
    notifyListeners();
  }

  /// محاكاة: شخص دفع ليراسلني.
  void simulateIncoming() {
    final p = me.price;
    final net = p * (100 - feePercent) ~/ 100;
    earned += net;
    (_chats['u1'] ??= []).add(Msg('مرحباً! (رسالة مدفوعة)', mine: false, paid: p));
    notifyListeners();
  }
}
