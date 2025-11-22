class UserModel
{
  final bool status;
  final String massege;

  UserModel({required this.status,required this.massege});
  factory UserModel.fromJson(Map<String,dynamic>json)
  {
    return UserModel(status: json['status'], massege: json['message']);
  }
}