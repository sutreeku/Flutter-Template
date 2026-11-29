import 'package:flutter_svg/flutter_svg.dart';
import 'package:komandor_start/shared/ui/locale_selector.dart';
import 'package:material_ui/material_ui.dart';

/// Auth top bar: Tomcell logo + locale selector.
class AuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AuthAppBar({super.key, this.showBack = false});

  final bool showBack;

  static const double _height = 56;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      titleSpacing: 16,
      title: Align(
        alignment: Alignment.centerLeft,
        child: SvgPicture.asset(
          'assets/icons/logo.svg',
          height: 22,
        ),
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Center(child: LocaleSelector()),
        ),
      ],
    );
  }
}
