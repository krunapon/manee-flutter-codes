// 1. Default constructor: no constructor declared
class Counter {
  int value = 0;
}

class UserSettings {
  final String theme;
  final bool notifications;

  // 2. Unnamed constructor
  UserSettings(this.theme, this.notifications);

  // 3. Named constructor
  UserSettings.defaultSettings() : theme = 'light', notifications = true;

  // 4. Factory constructor: runs logic, then calls another constructor
  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(json['theme'] as String, json['notifications'] as bool);
  }
}

void main() {
  final c = Counter(); // 1. default
  final s1 = UserSettings('dark', false); // 2. unnamed
  final s2 = UserSettings.defaultSettings(); // 3. named
  final s3 = UserSettings.fromJson(
    // 4. factory
    {'theme': 'dark', 'notifications': true},
  );

  print(c.value); // 0
  print('${s1.theme}, ${s1.notifications}'); // dark, false
  print('${s2.theme}, ${s2.notifications}'); // light, true
  print('${s3.theme}, ${s3.notifications}'); // dark, true
}
