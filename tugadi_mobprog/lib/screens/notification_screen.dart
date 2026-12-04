import 'package:flutter/material.dart';

import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              notif.Notification(
                name: 'BINI Aiah',
                imageUrl: 'assets/images/owl.jpg',
                post: 'Aiah',
                description: 'liked your post. â¤ï¸',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Colet',
                imageUrl: 'https://i.pravatar.cc/150?img=48',
                post: 'Colet',
                description: 'commented: Thank you for supporting BINI! ðŸŒ¸',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Maloi',
                post: 'Maloi',
                description: 'liked your photo. ðŸ’—',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Gwen',
                post: 'Gwen',
                description: 'mentioned you in a comment.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Stacey',
                post: 'Stacey',
                description: 'started following you.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Mikha',
                post: 'Mikha',
                description: 'liked your post. ðŸ”¥',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Jhoanna',
                post: 'Jhoanna',
                description: 'commented: Hello Blooms! ðŸŒ·',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Sheena',
                post: 'Sheena',
                description: 'reacted to your post with â¤ï¸.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Official',
                post: 'BINI',
                description: 'posted a new photo. ðŸŒ¸',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Aiah',
                imageUrl: 'assets/images/owl.jpg',
                post: 'Aiah',
                description: 'started following you.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Colet',
                imageUrl: 'https://i.pravatar.cc/150?img=48',
                post: 'Colet',
                description: 'mentioned you in a post.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Maloi',
                post: 'Maloi',
                description: 'commented: Love you, Blooms! ðŸ’•',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Gwen',
                post: 'Gwen',
                description: 'liked your comment.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Stacey',
                post: 'Stacey',
                description: 'shared a new update.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Mikha',
                post: 'Mikha',
                description: 'reacted to your photo. ðŸ”¥',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Jhoanna',
                post: 'Jhoanna',
                description: 'started following you.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Sheena',
                post: 'Sheena',
                description: 'commented: Keep shining! âœ¨',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Official',
                post: 'BINI',
                description: 'shared a new group photo.',
              ),
              Divider(),
              notif.Notification(
                name: 'BINI Maloi',
                post: 'Maloi',
                description: 'liked your recent post. ðŸŒ¸',
              ),
              Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
