
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/login_model.dart';
import 'package:plant_link/pages/dashboard_page.dart';
import 'package:plant_link/pages/register_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/login_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginModel _model = LoginModel();

  @override
  void dispose(){
    _model.dispose();
    super.dispose();
  }

  void _showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
        padding: .symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: 24,),
            Center(
              child: Image.asset('assets/images/plant_link_logo.png', height: 150,),
            ),
            SizedBox(height: 36,),
            Text(
              'WELCOME BACK',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: AppColorsWidget.primary,
              ),
            ),
            SizedBox(height: 6,),
            Text(
              'Sign in to continue your plant journey',
              style: TextStyle(
                fontSize: 13,
                color: AppColorsWidget.textMuted,
              ),
            ),
            SizedBox(height: 24,),
            LoginWidget(
              model: _model, 
              onForgotPassword: ()=> _showMessage('Forgot Password tapped'), 
              onLoginSuccess: (){
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (_)=> DashboardPage()));
              }
            ),
            SizedBox(height: 20,),
            _buildCreateAccountRow()
          ],
        ),
      )
      ),
    );
}

Widget _buildCreateAccountRow(){
  return Row(
    mainAxisAlignment: .center,
    children: [
      Text(
        'New to PlantLink? ',
        style: TextStyle(
          fontSize: 15, 
          color: AppColorsWidget.textMuted
        ),
      ),
      GestureDetector(
        onTap: ()=> Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (_) => RegisterPage()),
        ),
        child: Text(
          'Create Account',
          style : TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color:AppColorsWidget.primary,
          )
        ),
      )
    ],
  );
}
}