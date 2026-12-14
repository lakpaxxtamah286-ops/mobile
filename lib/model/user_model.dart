class UserModel {
  String id;
  String name;
  String email;
  String contact;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.contact,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'email': this.email,
      'contact': this.contact,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      contact: map['contact'] as String,
    );
  }
}