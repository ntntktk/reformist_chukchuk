import 'package:flutter/material.dart';

/// **📌 앱 로고 리스트 위젯**
class CCAppLogoList extends StatelessWidget {
  const CCAppLogoList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      // MainAxisAlignment.center, // 가운데 정렬
      children: [
        AppLogoItem(
          imagePath:
              'https://blog.kakaocdn.net/dn/kzi7t/btr5cDNPrV8/EAN9rKMIZl5IQmlL48PkMk/%EB%84%A4%EC%9D%B4%EB%B2%84%20%EB%A1%9C%EA%B3%A0%20%EC%95%84%EC%9D%B4%EC%BD%98.png?attach=1&knm=img.png',
          name: '네이버',
        ),
        AppLogoItem(
          imagePath:
              'https://i0.wp.com/designcompass.org/wp-content/uploads/2024/10/logo-kakao-1.png?fit=1600%2C1200&ssl=1',
          name: '카카오',
        ),
        AppLogoItem(
          imagePath:
              'https://vos.line-scdn.net/strapi-cluster-instance-bucket-84/brand_03_2e76928f15.jpeg',
          name: '라인',
        ),
        AppLogoItem(
          imagePath:
              'https://play-lh.googleusercontent.com/X5-X2S0t7G9dTGrPftk-5hXijqRDhwWKxGDs2gBm_kNPcAlO3re4exC_8nekvDhz-H0',
          name: '쿠팡',
        ),
        AppLogoItem(
          imagePath:
              'https://blog.kakaocdn.net/dn/MhC3B/btr5aFYaIfT/3nkShLRAIuCNvPcgXSh3VK/img.png',
          name: '배달의민족',
        ),
      ],
    );
  }
}

/// **📌 개별 앱 로고 아이템 위젯**
class AppLogoItem extends StatelessWidget {
  final String imagePath;
  final String name;

  const AppLogoItem({
    super.key,
    required this.imagePath,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: ClipOval(
            child: Image.network(imagePath, fit: BoxFit.cover),
            // Image.asset(imagePath, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
