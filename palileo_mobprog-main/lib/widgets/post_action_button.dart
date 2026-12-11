import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

/// Like / Comment / Share button used by both PostCard and DetailScreen.
class PostActionButton extends StatelessWidget {
  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  // When true (e.g. the post was liked) the chip is filled in.
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onPressed ?? () {},
      avatar: Icon(
        icon,
        size: ScreenUtil().setSp(16),
        color: isActive ? FB_TEXT_COLOR_WHITE : FB_PRIMARY,
      ),
      label: Text(label),
      labelStyle: TextStyle(
        color: isActive ? FB_TEXT_COLOR_WHITE : FB_DARK_PRIMARY,
        fontSize: ScreenUtil().setSp(12),
        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
      ),
      backgroundColor: isActive ? FB_PRIMARY : FB_SOFT_PRIMARY,
      side: BorderSide(color: isActive ? FB_PRIMARY : FB_LIGHT_PRIMARY),
      shape: const StadiumBorder(),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(4)),
    );
  }
}
