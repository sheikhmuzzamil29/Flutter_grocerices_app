import 'package:SliceCut/errors/errorMsg.dart';
import 'package:SliceCut/provider/login/login_provider.dart';
import 'package:SliceCut/utils/assets.dart';
import 'package:SliceCut/utils/share_perference.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController username_controller = TextEditingController();

  TextEditingController pass_controller = TextEditingController();

  GlobalKey<FormState> _key = GlobalKey<FormState>();

  SharePerference prefs = SharePerference();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SaveValues();
  }

  Future<void> SaveValues() async {
    debugPrint(await prefs.getString("Save_user"));
    final Saved_username = await prefs.getString("Save_user");
    final Saved_password = await prefs.getString("Save_pass");
    username_controller.text = Saved_username;
    pass_controller.text = Saved_password;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(Assets.logo),
                ),

                const SizedBox(height: 16),
                const Text(
                  "Welcome to SliceCut",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Sign up or sign in to continue your Shopping journey.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 32),
                Consumer<LoginProvider>(
                  builder: (context, provider, child) {
                    return TextFormField(
                      controller: username_controller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter Username";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3F4F6),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),

                        label: Text("Username"),
                        hintText: "Enter Username",
                        prefixIcon: Icon(Icons.person),
                        suffixIcon: IconButton(
                          onPressed: () {
                            Provider.of<LoginProvider>(
                              context,
                              listen: false,
                            ).clearText(username_controller);
                          },
                          icon: Icon(Icons.close),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Consumer<LoginProvider>(
                  builder: (context, provider, child) {
                    return TextFormField(
                      controller: pass_controller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter password";
                        }

                        return null;
                      },
                      onTap: () {
                        Provider.of<LoginProvider>(
                          context,
                          listen: false,
                        ).activeCall();
                      },
                      onChanged: (value) {
                        Provider.of<LoginProvider>(
                          context,
                          listen: false,
                        ).activeCall();
                      },
                      obscureText: provider.obsureText,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3F4F6),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        label: Text("Password"),
                        hintText: "Enter Password",
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          onPressed: () {
                            Provider.of<LoginProvider>(
                              context,
                              listen: false,
                            ).ChangeStateform();
                          },
                          icon: Icon(provider.icon),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.blueAccent),
                    ),
                  ),
                ),
                Consumer<LoginProvider>(
                  builder: (context, provider, child) {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: provider.active
                            ? null
                            : () {
                                if (_key.currentState!.validate()) {
                                  prefs.saveString(
                                    "Save_user",
                                    username_controller.text,
                                  );
                                  prefs.saveString(
                                    "Save_pass",
                                    pass_controller.text,
                                  );
                                  debugPrint(username_controller.text);
                                  try {
                                    Provider.of<LoginProvider>(
                                      context,
                                      listen: false,
                                    ).LoginSubmit(
                                      context,
                                      username_controller.text,
                                      pass_controller.text,
                                    );
                                  } on Errormsg catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(e.toString())),
                                    );
                                  }

                                  //debugPrint(provider.msg);
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            8,
                            241,
                            78,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Sign In",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Continue with Google",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
