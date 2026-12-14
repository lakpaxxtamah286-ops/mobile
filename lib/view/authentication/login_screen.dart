import 'package:flutter/material.dart';
import 'package:mobileapp/view/authentication/forget_password.dart';
import 'package:mobileapp/view/authentication/register_screen.dart';
import 'package:mobileapp/view/authentication/widgets/social_media_card.dart';
import 'package:mobileapp/view/dashboard/dashboard_screen.dart';
import 'package:mobileapp/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool checked=false;


  bool visibility = true;

  saveData(String userId) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('userId', userId);
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Sign in",style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 26
                ),),
              ],
            ),
            SizedBox(height: 10,),
            Text("Facebook is an American online social networking service owned by Meta Platforms",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 15,

            ),
              textAlign: TextAlign.center,
            ),
            Row(
              children: [
               Expanded(

                   child: SocialMediaCard(
                     label: "Facebook",
                     imagePath: "assets/images/facebook.png",
                   ),


               ),
                Expanded(

                    child: SocialMediaCard(label: "Google",
                    imagePath: "assets/images/google.png",
                    ),
                  ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Expanded(child: Divider(
                  thickness: 1,
                  color: Colors.grey,
                ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10,right: 10),
                  child: Text("OR"),
                ),
                Expanded(child: Divider(
                  thickness: 1,
                  color: Colors.grey,
                )
                ),
              ],
            ),
            SizedBox(height: 35),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hint: Text("shyam@gmail.com"),
                filled: true,
                fillColor: Colors.blue.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(10)

                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),

            ),



            SizedBox(height: 20),



            TextFormField(
              controller: passwordController,
              keyboardType: TextInputType.text,
              obscureText: visibility,
              decoration: InputDecoration(
                hint: Text("Password"),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },
                  icon: Icon(
                    visibility ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
                filled: true,
                fillColor: Colors.blue.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: (){}, child: Text("ForgetPassword")),),


            SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white
                    ),
                    onPressed: ()async {
                      final success = await vm.login(
                        emailController.text,
                        passwordController.text,
                      );
                      if (success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => DashboardScreen()
                          ),
                        );
                        // Navigator.pop(context);
                        //navigate garne

                    } else {
                        //error message dekhaune
                        Fluttertoast.showToast(
                            msg: vm.error ??"",    //(?? mark vaneko if null)
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.CENTER,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0
                        );
                      }
                    }, child: Text("Sign In"),
                ),
            ),
            TextButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => RegistrationScreen(),
                ),
              );
            },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Dont have an account? Signup"),
                  ],
                )),
          ],
        ),
      ),
      // bottomNavigationBar: ,
      // floatingActionButton: ,
      // drawer: ,
    );
  }
}