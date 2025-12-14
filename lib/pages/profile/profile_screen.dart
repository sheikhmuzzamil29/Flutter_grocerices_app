import 'package:SliceCut/pages/profile/account_info.dart';
import 'package:SliceCut/pages/profile/account_setting.dart';
import 'package:SliceCut/provider/main/main_provider.dart';
import 'package:SliceCut/provider/profile/profile_provider.dart';
import 'package:SliceCut/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint("profile build");
    Provider.of<ProfileProvider>(context, listen: false).getUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ProfileProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              SizedBox(height: 10),
              ListTile(
                leading: CircleAvatar(
                  child: SvgPicture.asset(SvgIcons.profileIcon, width: 50),
                ),
                title: Text(provider.SelectedUser.first['username'].toString()),
                subtitle: Text(provider.SelectedUser.first['email'].toString()),
              ),
              Consumer<MainProvider>(
                builder: (context, main_provider, child) {
                  return SwitchListTile(
                    value: main_provider.isDark,
                    onChanged: (value) {
                      Provider.of<MainProvider>(
                        context,
                        listen: false,
                      ).changeTheme(value);
                    },
                  );
                },
              ),
              SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.account_box),
                title: Text("Account Information"),
                trailing: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AccountInfo()),
                    );
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Account Setting"),
                trailing: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AccountSetting()),
                    );
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ),

              ListTile(
                leading: Icon(Icons.app_registration),
                title: Text("Copyright,2025 Licensed"),
              ),
            ],
          );
        },
      ),
    );
  }
}
