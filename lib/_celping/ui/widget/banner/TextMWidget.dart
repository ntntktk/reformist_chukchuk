import 'package:flutter/material.dart';

class TextMWidget extends StatelessWidget {
  final Map<String, dynamic> bannerComponent;

  const TextMWidget({Key? key, required this.bannerComponent})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return bannerComponent['image_url'] != null
        ? Container(
            width: MediaQuery.of(context).size.width,
            height: 473,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(bannerComponent['image_url']),
                fit: BoxFit.cover,
              ),
            ),
            padding: const EdgeInsets.only(top: 108, left: 32),
            child: bannerComponent['title'] != null
                ? Text(
                    bannerComponent['title']!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: bannerComponent['color'] == 'white'
                          ? Colors.white
                          : const Color(0xFF636363),
                    ),
                  )
                : null,
          )
        : Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              bannerComponent['title'] ?? '',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: bannerComponent['color'] == 'white'
                    ? Colors.white
                    : const Color(0xFF636363),
              ),
            ),
          );
  }
}
