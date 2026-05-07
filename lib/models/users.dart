class User {
  final int id;
  final String fname, lname, username, email, avatar;

  User({required this.id, required this.fname, required this.lname, required this.username, required this.email, required this.avatar});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fname: json['fname'],
      lname: json['lname'],
      username: json['username'],
      email: json['email'],
      avatar: json['avatar'],
    );
  }
}