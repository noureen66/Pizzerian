//Resources
//Radio group
//https://docs.flutter.dev/release/breaking-changes/radio-api-redesign

/*
LoginPage
└── Scaffold
  ├── AppBar
  │  |_ title
  │  
  └── body 
    └── Form 
      └── Column
        ├── TextFormField Username
        │  ├── controller
        │  ├── decoration 
        │  └── validator 
        ├── TextFormField password
        │  ├── controller 
        │  ├── decoration 
        │  ├── obscureText → true
        │  └── validator → validatePassword
        ├── Text("Gender")
        ├── Row
        │  ├── Radio
        │  ├── Text("Male")
        │  ├── Radio
        │  └── Text("Female")
        └── ElevatedButton
          └── child Login
 */

/*For Task 3: 1- RadioGroup
              2- Login Form */
              
import 'package:flutter/material.dart';
import 'package:my_app/pages/home.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int? _gender;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Validation
  String? validateUsername(String? val) {
    if (val!.isEmpty) {
      return "required field";
    } else if (val.length < 3) {
      return "username must be at least 3 chars";
    }
    return null;
  }

  String? validatePassword(String? val) {
    if (val!.isEmpty) {
      return "required field";
    } else if (val.length < 6) {
      return "password must be at least 6 chars";
    }
    return null;
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Something wrong")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Username
              TextFormField(
                controller: usernameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Username",
                ),
                validator: validateUsername,
              ),

              const SizedBox(height: 15),

              // Password
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Password",
                ),
                obscureText: true,
                validator: validatePassword,
              ),

              const SizedBox(height: 20),

              const Text(
                "Gender",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Radio<int>(
                    value: 0,
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value;
                      });
                    },
                  ),
                  const Text("Male"),

                  const SizedBox(width: 20),

                  Radio<int>(
                    value: 1,
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value;
                      });
                    },
                  ),
                  const Text("Female"),
                ],
              ),

              const SizedBox(height: 20),
              // Button
              ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
