class User {
  String? _email;
  String? _name;
  String? _phone;
  String? _token;
  String? _status;
  String? _password;

  User.signIn(this._email, this._password);

  User.signUp(this._name, this._email, this._password);

  User.token(this._token);

  User();

  // --- Factory fromJson ---
  factory User.fromJson(Map<String, dynamic> json) {
    return User()
      .._email = json['email']
      .._phone = json['phone']
      .._status = json['status'];

  }

  String get email => _email ?? "-";
  set email(String value) => _email = value;

  String get phone => _phone ?? "-";
  set phone(String value) => _phone = value;

  String get token => _token ?? "";
  set token(String value) => _token = value;

  String get password => _password ?? "-";
  set password(String value) => _password = value;

  String get status => _status ?? "-";
  set status(String value) => _status = value;

  String get name => _name ?? "-";
  set name(String value) => _name = value;
}
