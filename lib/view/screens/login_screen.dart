import 'package:flutter/material.dart';
import 'package:interview_project/view/screens/product_screen.dart';
import '../../view_modal/database-helper.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _login() async {
    if (_formKey.currentState!.validate()) {
      final user = await DatabaseHelper.instance
          .loginUser(emailController.text, passwordController.text);

      if (user != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Login Successful')));


        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductScreen()),
        );
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Invalid Credentials')));
      }
    }
  }

  void _getUser() async {
    if (emailController.text.isNotEmpty) {
      final user =
      await DatabaseHelper.instance.getUserByEmail(emailController.text);

      if (user != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'User: ${user['name']} | Email: ${user['email']}'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('User Not Found')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login & Get User')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (val) =>
                val!.isEmpty ? 'Enter Email' : null,
              ),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (val) =>
                val!.isEmpty ? 'Enter Password' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  onPressed: _login,
                  child: Text('Login')),
              SizedBox(height: 10),
              ElevatedButton(
                  onPressed: _getUser,
                  child: Text('Get User')),
            ],
          ),
        ),
      ),
    );
  }
}
