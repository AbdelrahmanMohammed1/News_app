import 'package:flutter/material.dart';
import 'package:news/core/colors.dart';
import 'package:news/screens/logIn.dart';
import 'package:news/screens/home_screen.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool isObsecurePassword = true;
  bool isObsecureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),

                  /// Email
                  _buildTextField(label: 'Email', icon: Icons.email),

                  const SizedBox(height: 16),

                  /// Password
                  _buildPasswordField(
                    label: 'Password',
                    isObsecure: isObsecurePassword,
                    onPressed: () {
                      setState(() {
                        isObsecurePassword = !isObsecurePassword;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  /// Confirm Password
                  _buildPasswordField(
                    label: 'Confirm Password',
                    isObsecure: isObsecureConfirm,
                    onPressed: () {
                      setState(() {
                        isObsecureConfirm = !isObsecureConfirm;
                      });
                    },
                  ),

                  const SizedBox(height: 30),

                  /// Sign Up Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(color: Colors.white70),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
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
      ),
    );
  }

  /// Normal TextField
  Widget _buildTextField({required String label, required IconData icon}) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// Password TextField
  Widget _buildPasswordField({
    required String label,
    required bool isObsecure,
    required VoidCallback onPressed,
  }) {
    return TextField(
      obscureText: isObsecure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.lock, color: Colors.white),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        suffixIcon: IconButton(
          onPressed: onPressed,
          icon: Icon(
            isObsecure ? Icons.visibility_off : Icons.visibility,
            color: Colors.white,
          ),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

/*import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});



  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.lightBlue,
          body:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Text('Sign Up ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,

                  ),
                ),
                SizedBox(height: 15,),
                TextField(
                  decoration: InputDecoration(
                  label: Text('Email'),
                    hint: Text('Email',
                        style:TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ) ,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.white12)

                    )
                  ),

                ),
                SizedBox(height: 15,),
                TextField(
                  obscureText: isObsecure,
                  decoration: InputDecoration(
                    label: Text('Password'),
                    hint: Text('password',
                      style:TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ) ,
                    ),
                    suffixIcon: IconButton(
                        onPressed: (){
                          isObsecure =!isObsecure;
                          setState(() {
                            print('1');
                          });
                        },
                        icon: Icon(
                            isObsecure == true?Icons.visibility_off
                        Icons.visibility_off_outlined,
                        color: Colors.white)
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.white)

                    ),
                  ),
                    ),

              ],
            ),
          ),


        )
    );
  }
}*/
