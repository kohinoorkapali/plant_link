
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/register_model.dart';
import 'package:plant_link/models/user_type_model.dart';
import 'package:plant_link/pages/login_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/register_widget.dart';
import 'package:plant_link/widgets/user_type_selector_widget.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final RegisterModel _model = RegisterModel();

  void dispose(){
    _model.dispose();
    super.dispose();
  }

  void _showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: .symmetric(horizontal: 20, vertical: 16),
          child: ListenableBuilder(
            listenable: _model,
            builder:(context, _) {
            return Column(
              crossAxisAlignment: .start,
              children: [
                Center(
                  child: Text(
                    'Create account',
                    style: TextStyle(
                      fontSize:20,
                      fontWeight: FontWeight.w700,
                      color: AppColorsWidget.textDark,
                    ),
                  ),
                ),
                SizedBox(height: 24,),
                Text(
                  'Join PlantLink',
                  style: TextStyle(
                    fontSize:10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: AppColorsWidget.primary,
                  ),
                ),
                SizedBox(height: 8,),
                Text(
                  'Make room for more green',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColorsWidget.textDark,
                  ),
                ),
                SizedBox(height: 6,),
                Text(
                  'Choose hoe you wnat to user PlantLink',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColorsWidget.textMuted,
                  ),
                ),
                SizedBox(height:16),
                UserTypeSelectorWidget(
                  selected: _model.userType, 
                  onChanged: _model.setUserType),
                
                SizedBox(height: 24,),
                RegisterWidget(
                  model: _model, 
                  onRegisterSuccess: () => _showMessage(
                    'Account created as ${_model.userType.label}'
                  ),
                  ),
                  SizedBox(height: 20),
                  _buildLoginRow(),
              ],
              );
          },
        )
      ),
      )
    );
  }

  Widget _buildLoginRow(){
    return Row(
      mainAxisAlignment: .center,
      children: [
        Text(
          'Already regsitered?',
          style: TextStyle(fontSize: 13, color: AppColorsWidget.textMuted,),
        ),
        GestureDetector(
          onTap: ()=> Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (_) => LoginPage()),
        ),
          child: Text(
            'Login',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColorsWidget.primary,
            ),
          ),
        )
      ],
    );
  }
}