import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/Network/auth/auth_service.dart';
import 'package:reader_app/providers/font_size_provider.dart';
import 'package:reader_app/providers/shared_preferences.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/login_screen.dart';

class ProfileSettingsPage extends StatefulWidget {
  const ProfileSettingsPage({super.key});

  @override
  State<ProfileSettingsPage> createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  // current font size state
  double? currentFontSize;
  // load current font size on init
  @override
  void initState() {
    super.initState();

    SharedPref.getFontSize().then((value) {
      setState(() {
        currentFontSize = value;
      });
    });
  }

  // Method to handle user logout
  Future<void> _logout() async {
    try {
      await signOutCurrentUser();
      if (mounted) {
        Provider.of<UserProvider>(context, listen: false).clearUser();
        await Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => LoginScreen()),
          (Route<dynamic> route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حدث خطأ أثناء تسجيل الخروج')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          // Various settings sections using expansion tiles
          _buildExpansionTile(
            context,
            icon: Icons.notifications_none,
            label: 'الإشعارات',
            subItems: [
              // _subItem(context, Icons.volume_up, 'نغمة الإشعارات'),
              // _subItem(context, Icons.vibration, 'الاهتزاز'),
            ],
          ),
          // expanding reading preferences section
          _buildExpansionTile(
            context,
            icon: Icons.menu_book_outlined,
            label: 'تفضيلات القراءة',
            subItems: [
              _themeModeToggle(context),
              _fontSizeDropItem(context, 'حجم الخط', currentFontSize),
            ],
          ),
          // expanding privacy section
          _buildExpansionTile(
            context,
            icon: Icons.lock_outline,
            label: 'الخصوصية',
            subItems: [
              _subItem(context, Icons.security, 'تغيير كلمة المرور'),
            ],
          ),
          // expanding help & support section
          _buildExpansionTile(
            context,
            icon: Icons.help_outline,
            label: 'المساعدة والدعم',
            subItems: [
              _subItem(context, Icons.info_outline, 'عن التطبيق'),
              _subItem(context, Icons.contact_support, 'تواصل معنا'),
            ],
          ),
          // A direct settings item for logout
          _settingsItem(
            context,
            icon: Icons.logout,
            label: 'تسجيل الخروج',
            labelColor: Theme.of(context).colorScheme.error,
            onTap: _logout,
            addBorder: false, // last item no border
          ),
        ],
      ),
    );
  }

  // A reusable expansion tile for settings sections
  Widget _buildExpansionTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required List<Widget> subItems,
  }) {
    final borderColor = Theme.of(context).dividerColor;

    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent, // remove expansion divider
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: borderColor, width: 1),
          ),
        ),
        child: ExpansionTile(
          shape: const RoundedRectangleBorder(side: BorderSide.none),
          collapsedShape: const RoundedRectangleBorder(side: BorderSide.none),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Icon(
            icon,
            color: Theme.of(context).textTheme.bodyMedium?.color,
            size: 28, // Increased icon size
          ),
          title: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          trailing:
              const Icon(Icons.expand_more, size: 28), // Increased icon size
          children: subItems,
        ),
      ),
    );
  }

  // A reusable settings item where it works with onTap immediately
  Widget _settingsItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? labelColor,
    bool addBorder = true,
  }) {
    final borderColor = Theme.of(context).dividerColor;

    return Container(
      decoration: BoxDecoration(
        border: addBorder
            ? Border(bottom: BorderSide(color: borderColor, width: 1))
            : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: labelColor ?? Theme.of(context).colorScheme.primary,
          size: 28, // Increased icon size
        ),
        title: Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: labelColor),
        ),
        onTap: onTap,
      ),
    );
  }

  // A reusable subitem for expansion tiles. ex, changing font size
  Widget _subItem(BuildContext context, IconData icon, String label) {
    return ListTile(
      leading: Icon(
        icon,
        color: Theme.of(context).textTheme.bodyMedium?.color, // opposite color
        size: 28, // Increased icon size
      ),
      title: Text(label, style: Theme.of(context).textTheme.bodyMedium),
      onTap: () {},
    );
  }

  // A toggle switch for theme mode (dark/light). Copied from deprecated file
  Widget _themeModeToggle(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return ListTile(
      leading: Icon(
        Icons.brightness_6,
        color: Theme.of(context).textTheme.bodyMedium?.color, // subitem color
        size: 18, // Increased icon size
      ),
      title: Text(isDarkMode ? 'الوضع الليلي' : 'الوضع النهاري',
          style: Theme.of(context).textTheme.bodyMedium),
      trailing: Transform.scale(
        scale: 1,
        child: Switch(
          value: isDarkMode,
          onChanged: (value) => themeProvider.toggleTheme(value),
          trackColor: WidgetStateProperty.resolveWith<Color>((states) {
            final brightness = Theme.of(context).brightness;
            if (brightness == Brightness.light) {
              return Colors.white;
            }
            return Theme.of(context).switchTheme.trackColor?.resolve(states) ??
                Colors.grey;
          }),
          materialTapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
    );
  }

  Widget _fontSizeDropItem(
    BuildContext context,
    String label,
    double? selectedValue,
  ) {
    return ListTile(
        leading: Icon(
          Icons.format_size,
          color: Theme.of(context).textTheme.bodyMedium?.color, // subitem color
          size: 18, // Increased icon size
        ),
        title: Text("حجم الخط", style: Theme.of(context).textTheme.bodyMedium),
        trailing: DropdownMenu(
            dropdownMenuEntries: const [
              DropdownMenuEntry<double>(value: 0.8, label: 'صغير'),
              DropdownMenuEntry<double>(value: 1, label: 'متوسط'),
              DropdownMenuEntry<double>(value: 1.2, label: 'كبير'),
            ],
            initialSelection: selectedValue,
            onSelected: (double? value) {
              if (value != null) {
                context.read<FontSizeProvider>().setFontSize(value);
              }
            }));
  }
}
