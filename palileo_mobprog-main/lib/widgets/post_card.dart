import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
    this.onLikePressed,
    this.onCommentPressed,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;
  final VoidCallback? onLikePressed;
  final VoidCallback? onCommentPressed;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int numOfLikes = widget.numOfLikes;
  bool isLiked = false;

  String get userName => widget.userName;
  String get postContent => widget.postContent;
  String get date => widget.date;
  bool get hasImage => widget.hasImage;
  String? get imageUrl => widget.imageUrl;
  String? get avatarUrl => widget.avatarUrl;

  void _like() {
    setState(() {
      numOfLikes++;
      isLiked = true;
    });
    widget.onLikePressed?.call();
  }

  String get _userInitials {
    final names = userName
        .trim()
        .split(RegExp(r'\s+'))
        .where((name) => name.isNotEmpty)
        .toList();

    if (names.isEmpty) return '?';
    if (names.length == 1) return names.first[0].toUpperCase();
    return '${names.first[0]}${names.last[0]}'.toUpperCase();
  }

  Widget _buildAvatarFallback() {
    return Text(
      _userInitials,
      style: TextStyle(
        color: Colors.white,
        fontSize: ScreenUtil().setSp(13),
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildImageSource({
    required String? source,
    required Widget fallback,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    final imagePath = source?.trim() ?? '';
    if (imagePath.isEmpty) return fallback;

    Widget errorBuilder(
      BuildContext context,
      Object error,
      StackTrace? stackTrace,
    ) {
      return fallback;
    }

    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: errorBuilder,
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: errorBuilder,
    );
  }

  Widget _buildAvatar() {
    final profileImageUrl = avatarUrl;
    final avatarSize = ScreenUtil().setWidth(40);

    return CircleAvatar(
      radius: avatarSize / 2,
      backgroundColor: FB_PRIMARY,
      child: profileImageUrl == null || profileImageUrl.isEmpty
          ? _buildAvatarFallback()
          : ClipOval(
              child: _buildImageSource(
                source: profileImageUrl,
                width: avatarSize,
                height: avatarSize,
                fallback: _buildAvatarFallback(),
              ),
            ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      color: FB_SOFT_PRIMARY,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: ScreenUtil().setSp(40),
            color: FB_PRIMARY,
          ),
          SizedBox(height: ScreenUtil().setHeight(6)),
          Text(
            'Image preview',
            style: TextStyle(
              color: FB_BLUE_GRAY,
              fontSize: ScreenUtil().setSp(12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostImage() {
    final postImageUrl = imageUrl;
    if (!hasImage && (postImageUrl == null || postImageUrl.isEmpty)) {
      return const SizedBox.shrink();
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: postImageUrl == null || postImageUrl.isEmpty
            ? _buildImagePlaceholder()
            : _buildImageSource(
                source: postImageUrl,
                width: double.infinity,
                fallback: _buildImagePlaceholder(),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl ?? '',
                profileImageUrl: avatarUrl ?? '',
                isLiked: isLiked,
                onLikesChanged: (likes) => setState(() {
                  numOfLikes = likes;
                  isLiked = true;
                }),
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: FB_DARKEST,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: FB_BLUE_GRAY,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: FB_LIGHT_PRIMARY,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: FB_DARKEST,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PostActionButton(
                    icon: Icons.thumb_up,
                    label: numOfLikes.toString(),
                    isActive: isLiked,
                    onPressed: _like,
                  ),
                  PostActionButton(
                    icon: Icons.chat_bubble,
                    label: 'Comment',
                    onPressed: widget.onCommentPressed,
                  ),
                  PostActionButton(icon: Icons.share, label: 'Share'),
                ],
              ),
              Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setSp(10),
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(36),
                      decoration: BoxDecoration(
                        color: FB_SOFT_PRIMARY,
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(18)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: FB_BLUE_GRAY,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: FB_PRIMARY,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
