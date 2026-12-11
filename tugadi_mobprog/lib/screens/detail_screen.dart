import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

ImageProvider? resolveDetailImage(String path) {
  final value = path.trim();

  if (value.isEmpty) return null;

  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }

  return AssetImage(value);
}

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final num numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late num currentLikes;

  @override
  void initState() {
    super.initState();
    currentLikes = widget.numOfLikes;
  }

  void likePost() {
    setState(() {
      currentLikes++;
    });
  }

  Widget buildProfileImage() {
    final image = resolveDetailImage(widget.profileImageUrl);

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: Colors.grey.shade300,
      child: ClipOval(
        child: SizedBox(
          width: 44.r,
          height: 44.r,
          child: image == null
              ? const Icon(Icons.person, color: Colors.grey)
              : Image(
                  image: image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.person, color: Colors.grey);
                  },
                ),
        ),
      ),
    );
  }

  Widget buildPostImage() {
    final image = resolveDetailImage(widget.imageUrl);

    if (image == null) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Image(
        image: image,
        width: double.infinity,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 180.h,
            color: Colors.grey.shade200,
            alignment: Alignment.center,
            child: const Icon(
              Icons.broken_image,
              size: 40,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          'Post',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Card(
          color: Colors.white,
          margin: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: 10.h,
          ),
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    buildProfileImage(),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4.w),
                              Icon(
                                Icons.public,
                                size: 14.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz),
                  ],
                ),
                SizedBox(height: 12.h),
                CustomText(
                  text: widget.postContent,
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
                buildPostImage(),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Icon(
                      Icons.thumb_up,
                      color: fbPrimary,
                      size: 16.sp,
                    ),
                    SizedBox(width: 5.w),
                    CustomText(
                      text: currentLikes.toString(),
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: likePost,
                        style: TextButton.styleFrom(
                          foregroundColor: fbDarkPrimary,
                        ),
                        icon: const Icon(Icons.thumb_up_outlined),
                        label: const Text('Like'),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: fbDarkPrimary,
                        ),
                        icon: const Icon(Icons.comment_outlined),
                        label: const Text('Comment'),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: fbDarkPrimary,
                        ),
                        icon: const Icon(Icons.share_outlined),
                        label: const Text('Share'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
