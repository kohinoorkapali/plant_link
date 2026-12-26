
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  const CustomTextFieldWidget({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.obscureText= false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.validator,
    });

    OutlineInputBorder _border(Color color, {double width =1}){
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color, width: width),
      );
    }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight(700),
            color: Colors.black,
          ),
        ),
         const SizedBox(height: 8,),
         TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(fontSize: 15, color: AppColorsWidget.textDark),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: AppColorsWidget.textMuted),
            filled:true,
            fillColor: AppColorsWidget.fieldFill,
            suffixIcon: suffixIcon,
            contentPadding: .symmetric(horizontal: 14, vertical: 16),
            enabledBorder: _border(AppColorsWidget.fieldBorder),
            focusedBorder: _border(AppColorsWidget.primary),
            errorBorder: _border(AppColorsWidget.error)
          ),
         )
      ],
    );
  }
}