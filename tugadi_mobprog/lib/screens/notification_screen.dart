import 'package:flutter/material.dart';

import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'name': 'Jerome D. Tugadi',
        'post': 'Pantrapiko',
        'avatar': 'https://i.pravatar.cc/150?img=12',
        'image': 'https://picsum.photos/800/500',
        'date': 'November 11',
        'likes': 100,
      },
      {
        'name': 'ABS-CBN News',
        'post': 'P-POP NAGMANEHO NG HINDI HAWAK ANG MANIBELA',
        'avatar': 'https://logo.clearbit.com/abs-cbn.com',
        'image': 'https://picsum.photos/800/501',
        'date': 'November 11',
        'likes': 1000,
      },
      {
        'name': 'BINI Aiah',
        'post': 'Hello Blooms! Thank you for always supporting us. We love you!',
        'avatar': 'https://i.pravatar.cc/150?img=47',
        'image': 'https://picsum.photos/800/512',
        'date': 'November 17',
        'likes': 15000,
      },
      {
        'name': 'BINI Colet',
        'post': 'Keep smiling and spreading positive energy!',
        'avatar': 'https://i.pravatar.cc/150?img=48',
        'image': 'https://picsum.photos/800/513',
        'date': 'November 17',
        'likes': 18000,
      },
      {
        'name': 'BINI Maloi',
        'post': 'Hiii Blooooms! Miss na namin kayo!',
        'avatar': 'https://i.pravatar.cc/150?img=49',
        'image': 'https://picsum.photos/800/514',
        'date': 'November 18',
        'likes': 25000,
      },
      {
        'name': 'BINI Gwen',
        'post': 'Always believe in yourself. You are stronger than you think!',
        'avatar': 'https://i.pravatar.cc/150?img=50',
        'image': 'https://picsum.photos/800/515',
        'date': 'November 18',
        'likes': 17000,
      },
      {
        'name': 'BINI Stacey',
        'post': 'Serving confidence and good vibes today!',
        'avatar': 'https://i.pravatar.cc/150?img=51',
        'image': 'https://picsum.photos/800/516',
        'date': 'November 19',
        'likes': 22000,
      },
      {
        'name': 'BINI Mikha',
        'post': 'Thank you Blooms for making every moment special.',
        'avatar': 'https://i.pravatar.cc/150?img=52',
        'image': 'https://picsum.photos/800/517',
        'date': 'November 19',
        'likes': 30000,
      },
      {
        'name': 'BINI Jhoanna',
        'post': 'Leadership is about growing together. Love you, girls!',
        'avatar': 'https://i.pravatar.cc/150?img=53',
        'image': 'https://picsum.photos/800/518',
        'date': 'November 20',
        'likes': 20000,
      },
      {
        'name': 'BINI Sheena',
        'post': 'Dance, laugh, and enjoy every little moment!',
        'avatar': 'https://i.pravatar.cc/150?img=54',
        'image': 'https://picsum.photos/800/519',
        'date': 'November 20',
        'likes': 19000,
      },
      {
        'name': 'BINI Official',
        'post': 'WALO HANGGANG DULO! Thank you for your endless love and support, Blooms!',
        'avatar': 'https://i.pravatar.cc/150?img=55',
        'image': 'https://picsum.photos/800/520',
        'date': 'November 21',
        'likes': 50000,
      },
      {
        'name': 'ABS-CBN News',
        'post': 'BINI, PATULOY NA NAGHAHATID NG PRIDE SA OPM AT PINOY POP MUSIC',
        'avatar': 'https://logo.clearbit.com/abs-cbn.com',
        'image': 'https://picsum.photos/800/521',
        'date': 'November 21',
        'likes': 12000,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView.separated(
          itemCount: notifications.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final post = notifications[index];

            return notif.Notification(
              name: post['name'] as String,
              post: post['post'] as String,
              description: 'shared a new post.',
              imageUrl: post['avatar'] as String,
              profileImageUrl: post['avatar'] as String,
              postContent: post['post'] as String,
              postImageUrl: post['image'] as String,
              date: post['date'] as String,
              numOfLikes: post['likes'] as int,
            );
          },
        ),
      ),
    );
  }
}
