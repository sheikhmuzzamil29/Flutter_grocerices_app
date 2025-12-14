import 'package:SliceCut/provider/profile/profile_provider.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class AccountInfo extends StatelessWidget {
  const AccountInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Account information")),
      body: Consumer<ProfileProvider>(
        builder: (context, provider, child) {
          return Center(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "First name: ${provider.SelectedUser.first['firstname']}",
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "Last name: ${provider.SelectedUser.first['lastname']}",
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text("Email:${provider.SelectedUser.first['email']}"),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Phone Number: ${provider.SelectedUser.first['phone']}",
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "Address: ${provider.SelectedUser.first['address']}",
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
