class User{
    final String id;
    final String userName;


    const User({required this.userName,required this.id});

    factory User.fromJson(Map<String,dynamic> json){
      return User(id:json['_id'],userName: json['userName']);
    }  
}


class SignUpModel{
   final String message;
   final User user;

   const SignUpModel({required this.message ,required this.user});

   factory SignUpModel.fromJson(Map<String,dynamic> json){
      return SignUpModel(message: json['message'] as String ,user:User.fromJson(json['data'] as Map<String,dynamic>));
    } 

}