import 'package:SliceCut/Models/auth_request.dart';
import 'package:SliceCut/Models/token.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:SliceCut/utils/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoginProvider with ChangeNotifier {
  ApiClient api;
  bool obsureText = true;
  IconData icon = Icons.visibility_off;
  String? msg;
  bool isloading = false;
  LoginProvider({required this.api});
  bool active = true;
  void activeCall() {
    active = false;
    notifyListeners();
  }

  void ChangeStateform() {
    obsureText = !obsureText;
    icon = obsureText ? Icons.visibility_off : Icons.visibility;

    notifyListeners();
  }

  void clearText(TextEditingController controller) {
    controller.clear();
  }

  Future<void> LoginSubmit(
    BuildContext context,
    String username,
    String password,
  ) async {
    isloading = true;
    final req = AuthRequest(username: username, password: password).tojson();
    try {
      final res = await api.getloginrequest(req);
      if (res.statusCode == 201) {
        Map<String, dynamic> responsebody = res.data;
        final result = Token.fromjson(responsebody);
        if (result.token_value != null) {
          await Navigator.pushReplacementNamed(
            context,
            RouterGenerator.navigator,
          );
        }
      } else if (res.statusCode == 401) {
        throw "Invalid username password";
      }
      // } else if (res.statusCode == 401) {
      //   isloading = false;
      //   msg = "Enter valid username and password";
      // } else {
      //   msg = "Network connection error";
      //   // ScaffoldMessenger.of(context).showSnackBar(
      //   //   SnackBar(content: Text("please enter username and password")),
      //   // );
      // }
    } catch (e) {
      isloading = false;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("invalid username and password")));
    }
    notifyListeners();
  }
}
