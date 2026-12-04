import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'image_source.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;

  Widget _buildAvatar() {
    final radius = ScreenUtil().setWidth(23);
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_SECONDARY,
      child: ClipOval(
        child: ImageSource(
          source: imageUrl,
          width: radius * 2,
          height: radius * 2,
          fallback: Icon(
            Icons.person,
            size: ScreenUtil().setSp(24),
            color: FB_TEXT_COLOR_WHITE,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
        vertical: ScreenUtil().setHeight(12),
      ),
      child: Row(
        children: [
          _buildAvatar(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: FB_DARK_PRIMARY,
                    fontSize: ScreenUtil().setSp(15),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  post,
                  style: TextStyle(
                    color: FB_DARKEST,
                    fontSize: ScreenUtil().setSp(13),
                  ),
                ),
                if (description.trim().isNotEmpty)
                  Text(
                    description,
                    style: TextStyle(
                      color: FB_BLUE_GRAY,
                      fontSize: ScreenUtil().setSp(12),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: FB_BLUE_GRAY,
            size: ScreenUtil().setSp(20),
          ),
        ],
      ),
    );
  }
}
