import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';
import '../screens/detail_screen.dart';

ImageProvider? getInfoImage(String? path) {
  if (path == null || path.trim().isEmpty) return null;

  final value = path.trim();

  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }

  return AssetImage(value);
}

class Notification extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? postContent;
  final String? postImageUrl;
  final String? profileImageUrl;
  final String date;
  final int numOfLikes;

  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.postContent,
    this.postImageUrl,
    this.profileImageUrl,
    this.date = '',
    this.numOfLikes = 0,
  });

  @override
  Widget build(BuildContext context) {
    final image = getInfoImage(profileImageUrl ?? imageUrl);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: postContent ?? description,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: postImageUrl ?? '',
              profileImageUrl: profileImageUrl ?? imageUrl ?? '',
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.grey.shade300,
              child: ClipOval(
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: image == null
                      ? const Icon(Icons.person, color: Colors.grey)
                      : Image(
                          image: image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              color: Colors.grey,
                            );
                          },
                        ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 18.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: 13.sp,
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: 12.sp,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? profileImageUrl;
  final String date;
  final int numOfLikes;
  final bool atProfile;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.profileImageUrl,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final image = getInfoImage(profileImageUrl ?? imageUrl);

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfile) {
            
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
              userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl ?? '',
                  profileImageUrl: profileImageUrl ?? imageUrl ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            image == null
                ? (icon ?? const Icon(Icons.person))
                : CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundImage: image,
                    onBackgroundImageError: (exception, stackTrace) {},
                  ),
            SizedBox(
              width: ScreenUtil().setWidth(10),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: ScreenUtil().setHeight(5),
                  ),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}



