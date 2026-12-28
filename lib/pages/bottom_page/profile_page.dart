
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/pages/login_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  void _openPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(title),
          ),
          body: Center(
            child: Text('$title page'),
          ),
        ),
      ),
    );
  }

  //Goes to login and removes all pages
  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  //Draws on menu row
  Widget _menuTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    Color color = AppColorsWidget.primary,
  }) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1), // yo k ho bujnu parxa
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: .bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12),
        ),
        trailing: const Icon(Icons.chevron_right_sharp),
      ),
    );
  }

  Widget _header() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColorsWidget.primary,
        borderRadius: .vertical(bottom: .circular(24)),
      ),
      child: const SafeArea(
        child: Padding(
          padding: .all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 36,
                child: Icon(
                  Icons.person,
                  size: 40,
                ),
              ),
              SizedBox(
                width: 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Ram Shrestha',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: .bold,
                      ),
                    ),
                    Text(
                      'ram@gmail.com',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Text('98463456', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _header(),
        Expanded(
          child: ListView(
            padding: const .all(16),
            children: [
              _menuTile(Icons.edit_outlined, 'Edit Profile', 'Personal detail and profile photo', ()=> _openPage(context, 'Edit Profile')),
              _menuTile(Icons.inventory_2_outlined, 'My Orders', 'Track and Manage ou pruchases', ()=> _openPage(context, 'My Orders')),
              _menuTile(Icons.favorite_border, 'Favorites', 'Plants you have saved', ()=> _openPage(context, 'Favorites')),
              _menuTile(Icons.location_on_outlined, 'Saved Address', 'Manage your deliveruy locations', ()=> _openPage(context, 'Saved Address')),
              _menuTile(Icons.edit_outlined, 'Payment Methods', 'Manage available payment methods ', ()=> _openPage(context, 'Payment Methods')),
              _menuTile(Icons.edit_outlined, 'Settings', 'Notification , passowrd and privacy', ()=> _openPage(context, 'Settings')),
              _menuTile(Icons.edit_outlined, 'Log Out', 'Sign out of your account', ()=> _logout(context), color: AppColorsWidget.error),
            ],
          ),
        ),
      ],
    );
  }
}
