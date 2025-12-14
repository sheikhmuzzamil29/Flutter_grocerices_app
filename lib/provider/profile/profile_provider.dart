import 'package:SliceCut/Models/auth_request.dart';
import 'package:SliceCut/Models/users.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:SliceCut/utils/share_perference.dart';
import 'package:flutter/widgets.dart';

class ProfileProvider with ChangeNotifier {
  bool actionBtn = false;
  List<Map> SelectedUser = [];
  List<Users>? userResult;
  ApiClient api;
  AuthRequest authRequest = AuthRequest();
  SharePerference perference = SharePerference();
  ProfileProvider({required this.api});
  Future<void> getAllUsers() async {
    final response = await api.allUsers();
    if (response.statusCode == 200) {
      List responseBody = response.data;
      userResult = responseBody
          .map((e) => Users.fromjson(Map<String, dynamic>.from(e)))
          .toList();
      debugPrint(userResult.toString());
    }
  }

  void getUser() async {
    final userName = await perference.getString("Save_user");
    final userPassword = authRequest.password;
    await getAllUsers();
    debugPrint(userName);
    debugPrint(userResult!.first.username);
    for (int i = 0; i < userResult!.length; i++) {
      if (userResult![i].username == userName) {
        debugPrint(userResult![i].id.toString());
        final uid = userResult![i].id.toString();
        final firstName = userResult![i].username.toString();
        final email = userResult![i].email.toString();
        final firstname = userResult![i].name['firstname'].toString();
        final lastname = userResult![i].name['lastname'].toString();
        final phone = userResult![i].phone.toString();
        final address = userResult![i].address['city'].toString();
        if (SelectedUser.isEmpty) {
          SelectedUser.add({
            'id': uid,
            'username': firstName,
            'email': email,
            'phone': phone,
            'firstname': firstname,
            'lastname': lastname,
            'address': address,
          });
        }
      }
    }
    debugPrint(SelectedUser.toString());
    notifyListeners();
  }

  void changeUsernameOrEmail(String Newusername, String NewEmail) {
    if (SelectedUser.isNotEmpty) {
      if (Newusername.isNotEmpty || NewEmail.isNotEmpty) {
        SelectedUser.first['username'] = Newusername;
        SelectedUser.first['email'] = NewEmail;
        debugPrint(SelectedUser.toString());
      }
    }
    notifyListeners();
  }
}
