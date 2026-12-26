
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/login_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/custom_text_field_widget.dart';

class LoginWidget extends StatefulWidget {
  final LoginModel model;
  final VoidCallback onForgotPassword;
  final VoidCallback onLoginSuccess;
  const LoginWidget({
    super.key,
    required this.model,
    required this.onForgotPassword,
    required this.onLoginSuccess,
    });

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future <void> _submit() async{
    if(!_formKey.currentState!.validate()) return;
    final success = await widget.model.login(
      email: _emailController.text.trim(), 
      gpassword: _passwordController.text);

      if(success && mounted){
        widget.onLoginSuccess();
      }
  }
  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    return ListenableBuilder(
      listenable: model,
       builder: (context, _){
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              CustomTextFieldWidget(
                label: 'Email', 
                controller: _emailController,
                keyboardType: .emailAddress,
                validator: model.validateEmail,
              ),
              SizedBox(height: 18,),
              CustomTextFieldWidget(
                label: 'Password', 
                controller: _passwordController,
                obscureText: true,
                validator: model.validatePassword,
              ),
              Align(
                alignment: .centerRight,
                child: TextButton(
                  onPressed: widget.onForgotPassword, 
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AppColorsWidget.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                  )
                ),
              )
              ),
              const SizedBox(height :6),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: model.isLoading
                    ? null
                    :_submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorsWidget.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: AppColorsWidget.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: .circular(10)
                    )
                  ),
                  child: model.isLoading
                  ? SizedBox(
                    height :22,
                    width :22 ,         
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),       
                  )
                  :Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700
                    ),
                  )
                ),
              )
            ],
          )
        );
       }
    );
  }
}