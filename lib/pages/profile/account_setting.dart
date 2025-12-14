import 'package:SliceCut/provider/profile/profile_provider.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class AccountSetting extends StatelessWidget {
  AccountSetting({super.key});
  final newEmailcontroller = TextEditingController();
  final newUsernamecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Update Account",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<ProfileProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: TextFormField(
                  controller: newUsernamecontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Change username",
                    label: Text(provider.SelectedUser.first['username']),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: TextFormField(
                  controller: newEmailcontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                    hintText: "change Email",
                    label: Text(provider.SelectedUser.first['email']),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 20),
                child: ElevatedButton(
                  onPressed: provider.actionBtn
                      ? null
                      : () {
                          Provider.of<ProfileProvider>(
                            context,
                            listen: false,
                          ).changeUsernameOrEmail(
                            newUsernamecontroller.text,
                            newEmailcontroller.text,
                          );
                        },
                  child: Text("change"),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
