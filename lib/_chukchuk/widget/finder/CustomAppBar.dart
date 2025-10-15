import 'package:flutter/material.dart';

/// **1. 네비게이션 바**
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.grey[200],
      elevation: 0,
      title: const Text("멘토 찾기",
          style: TextStyle(color: Colors.black, fontSize: 18)),
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications, color: Colors.black),
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 16.0),
          child: Center(
            child: Text("멘토신청",
                style: TextStyle(color: Colors.black, fontSize: 14)),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
