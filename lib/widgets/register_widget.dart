
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/register_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/custom_text_field_widget.dart';

class RegisterWidget extends StatefulWidget {
  final RegisterModel model;
  final VoidCallback onRegisterSuccess;

  const RegisterWidget({
    super.key,
    required this.model,
    required this.onRegisterSuccess
    });

  @override
  State<RegisterWidget> createState() => _RegisterWidgetState();
}

class _RegisterWidgetState extends State<RegisterWidget> {
  final _formKey = GlobalKey<FormState>();
    final _nameController = TextEditingController();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _confirmPasswordController = TextEditingController();
    final _nurseryNameControler = TextEditingController();
    final _nurseryLocationController = TextEditingController();

    @override
    void dispose(){
      _nameController.dispose();
      _emailController.dispose();
      _passwordController.dispose();
      _confirmPasswordController.dispose();
      _nurseryLocationController.dispose();
      _nurseryNameControler.dispose();
      super.dispose();
    }

    Future<void> _submit()async{
      if(!_formKey.currentState!.validate()) return;

      final model =  widget.model;
      final success = await model.register(
        fullName: _nameController.text.trim(),
        email:_emailController.text.trim(),
        password: _passwordController.text,
        nurseryName:
          model.isNurseryProvider? _nurseryNameControler.text.trim(): null,
          nurseryLocation: model.isNurseryProvider
            ?_nurseryLocationController.text.trim()
            :null,
      );
      if (success && mounted){
        widget.onRegisterSuccess();
      }
    }

    Widget _visibilityButton(bool obscured, VoidCallback onPressed){
      return IconButton(
        onPressed: onPressed, 
        icon: Icon(
          obscured 
            ? Icons.visibility_off_outlined
            : Icons.visibility_off_outlined,
            color: AppColorsWidget.textMuted,
        )
      );
    }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    final _gap = SizedBox(height: 16,);
    return Form(
      key: _formKey,//yo rakhe paxi fields empty message aauxa from register model
      child: Column(
        crossAxisAlignment: .start,
        children: [
          CustomTextFieldWidget(
            label: 'Full Name', 
            controller: _nameController,
            validator: model.validateFullName,
            ),
            _gap,
            CustomTextFieldWidget(
              label: 'Email', 
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: model.validateEmail
              ),
              _gap,
              CustomTextFieldWidget(
              label: 'Password', 
              controller: _passwordController,
              obscureText: model.obscurePassword,
              validator: model.validatePaswword,
              suffixIcon: _visibilityButton(
                model.obscurePassword,
                model.tooglePasswordVisibility
              ),
              ),
              _gap,
              CustomTextFieldWidget(
              label: 'Confirm Password', 
              controller: _confirmPasswordController,
              obscureText: model.obscureConfirmPassword,
              validator:(value)=> model.validateConfirmPassword(
                value,
                _passwordController.text,
              ),
              suffixIcon: _visibilityButton(
                model.obscureConfirmPassword,
                model.toogleConfirmPasswordVisibility,
              ),
              ),
              _gap,
              if(model.isNurseryProvider)...[
                SizedBox(height: 16,),
                CustomTextFieldWidget(
                  label: 'Nursery Name', 
                  controller: _nurseryNameControler,
                  validator: model.validateNurseryName,),
                  _gap,
                  SizedBox(height: 16,),
                  CustomTextFieldWidget(
                    label: 'Nursery Location', 
                    controller: _nurseryLocationController,
                  )
              ],
              _gap,
              SizedBox(
                width: double.infinity,
                height:50,
                child: ElevatedButton(
                  onPressed: model.isLoading
                    ? null
                    : _submit, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorsWidget.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: AppColorsWidget.primary.withOpacity(0.06),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                  child: model.isLoading
                    ? SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                    :const Text(
                      'Create account',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight(700)
                      ),
                    )
                  ),
              )
        ],
      ));
  }
}
    
