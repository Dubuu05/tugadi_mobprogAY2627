import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

ImageProvider? resolveCardImage(String? path) {
  if (path == null || path.trim().isEmpty) return null;

  final value = path.trim();

  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }

  return AssetImage(value);
}

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarUrl;
  final String? postImageUrl;
  final bool isAbsCbn;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarUrl,
    this.postImageUrl,
    this.isAbsCbn = false,
  });

  Widget buildFallbackAvatar() {
    if (isAbsCbn) {
      return Container(
        color: Colors.white,
        alignment: Alignment.center,
        child: const Text(
          'ABS-CBN',
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      );
    }

    return const Icon(Icons.person, color: Colors.grey);
  }

  Widget buildAvatar() {
    final image = resolveCardImage(avatarUrl);

    return CircleAvatar(
      radius: 20.r,
      backgroundColor: Colors.grey.shade300,
      child: ClipOval(
        child: SizedBox(
          width: 40.w,
          height: 40.h,
          child: image == null
              ? buildFallbackAvatar()
              : Image(
                  image: image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return buildFallbackAvatar();
                  },
                ),
        ),
      ),
    );
  }

  Widget buildPostImage() {
    final image = resolveCardImage(postImageUrl);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: image == null
          ? Container(
              height: 180.h,
              width: double.infinity,
              color: Colors.grey.shade200,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.grey,
                    ),
                    Text('No image available'),
                  ],
                ),
              ),
            )
          : Image(
              image: image,
              width: double.infinity,
              height: 180.h,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;

                return Container(
                  height: 180.h,
                  color: Colors.grey.shade200,
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180.h,
                  width: double.infinity,
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image, size: 40, color: Colors.grey),
                        Text('Image unavailable'),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget postAction({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: fbDarkPrimary,
          padding: EdgeInsets.symmetric(vertical: 8.h),
        ),
        icon: Icon(icon, size: 18.sp),
        label: CustomText(
          text: label,
          fontSize: 12.sp,
          color: fbDarkPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: postImageUrl ?? '',
              profileImageUrl: avatarUrl ?? '',
            ),
          ),
        );
      },
      child: Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                buildAvatar(),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Icon(Icons.public, color: Colors.grey, size: 14.sp),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            CustomText(text: postContent, fontSize: 14.sp, color: Colors.black),
            SizedBox(height: 10.h),
            if (postImageUrl != null) buildPostImage(),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.thumb_up, color: fbPrimary, size: 16.sp),
                SizedBox(width: 5.w),
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: 12.sp,
                  color: Colors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                postAction(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onPressed: () {},
                ),
                postAction(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onPressed: () {},
                ),
                postAction(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                buildAvatar(),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    alignment: Alignment.centerLeft,
                    height: 38.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    ));
  }
}


