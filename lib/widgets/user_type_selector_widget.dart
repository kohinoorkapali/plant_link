
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/user_type_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class UserTypeSelectorWidget extends StatelessWidget {
  final UserTypeModel selected;
  final ValueChanged<UserTypeModel> onChanged;
  const UserTypeSelectorWidget({
    super.key,
    required this.selected,
    required this.onChanged,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColorsWidget.toggleBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: UserTypeModel.values.map((type){
          return Expanded(child: _buildOption(type));
        }).toList(),
      ),
    );
  }

  Widget _buildOption(UserTypeModel type){
    final isSelected = type ==selected;
    return GestureDetector(
      onTap: ()=>onChanged(type),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: .symmetric(vertical: 14),
        alignment: .center,
        decoration: BoxDecoration(
          color: isSelected 
          ? Colors.white
          : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
          ?[
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6, 
              offset: Offset(0,2))
          ]
          :[],
        ),
        child:Text(
            type.label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight(700),
              color: isSelected
              ? AppColorsWidget.primary
              :AppColorsWidget.textDark,
            ),
          ),
      ),
    );

  }
}