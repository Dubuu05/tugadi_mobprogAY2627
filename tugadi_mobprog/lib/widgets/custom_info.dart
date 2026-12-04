import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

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

  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final image = getInfoImage(imageUrl);

    return Padding(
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
                          return const Icon(Icons.person, color: Colors.grey);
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
    );
  }
}

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final image = getInfoImage(imageUrl);

    return ListTile(
      leading:
          icon ??
          CircleAvatar(
            backgroundColor: Colors.grey.shade200,
            backgroundImage: image,
            child: image == null
                ? const Icon(Icons.info_outline, color: Colors.grey)
                : null,
          ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$post\n$description'),
      isThreeLine: true,
    );
  }
}
