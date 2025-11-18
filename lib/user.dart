// lib/user.dart
class User {
  int? UserID;
  String? FirstName;
  String? LastName;
  String? Email;
  String? Mobile;
  String? DOB;    // store as ISO "yyyy-MM-dd" or empty
  String? City;
  String? Gender;
  String? Hobbies;
  String? Password;
  bool IsFav;

  User({
    this.UserID,
    this.FirstName,
    this.LastName,
    this.Email,
    this.Mobile,
    this.DOB,
    this.City,
    this.Gender,
    this.Hobbies,
    this.Password,
    this.IsFav = false,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'FirstName': FirstName ?? '',
      'LastName': LastName ?? '',
      'Email': Email ?? '',
      'Mobile': Mobile ?? '',
      'DOB': DOB ?? '',
      'City': City ?? '',
      'Gender': Gender ?? '',
      'Hobbies': Hobbies ?? '',
      'Password': Password ?? '',
      'IsFav': IsFav ? 1 : 0,
    };
    if (UserID != null) map['UserID'] = UserID;
    return map;
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      UserID: map['UserID'] as int?,
      FirstName: map['FirstName']?.toString(),
      LastName: map['LastName']?.toString(),
      Email: map['Email']?.toString(),
      Mobile: map['Mobile']?.toString(),
      DOB: map['DOB']?.toString(),
      City: map['City']?.toString(),
      Gender: map['Gender']?.toString(),
      Hobbies: map['Hobbies']?.toString(),
      Password: map['Password']?.toString(),
      IsFav: (map['IsFav'] ?? 0) == 1,
    );
  }

  @override
  String toString() {
    return 'User{UserID:$UserID, FirstName:$FirstName, Email:$Email, IsFav:$IsFav}';
  }
}
