import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/page/mentor/registration/MentorRegistrationScreen.dart';
import 'package:lms_app/_chukchuk/page/profile/MentorProfileHeaderEditScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';

import 'package:lms_app/_chukchuk/widget/home/HomeChewingChatCarouselBanner.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';

class CCMenteeProfileScreen extends ConsumerWidget {
  const CCMenteeProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      // backgroundColor: Colors.grey[200], // 전체 배경색
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : MenteeProfileBody(user: user),
    );
  }
}

class MenteeProfileBody extends ConsumerWidget {
  final Member user;
  const MenteeProfileBody({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            MenteeProfileHeader(theme: themeRef, user: user),
            // _buildHeader(context, user),
            SizedBox(height: 15.h),
            MenteeProfileStatsBox(theme: themeRef),
            // _buildProfileStats(),
            const SizedBox(height: 10),
            HomeChewingChatCarouselBanner(),
            // _buildBanner(),
            const SizedBox(height: 10),
            _buildMenu(ref, context),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(WidgetRef ref, BuildContext context) {
    final List<Map<String, dynamic>> menuSections = [
      {
        'header': '내 정보 관리',
        'items': [
          '관심 회사, 직무, 키워드 설정',
          '북마크한 멘토 보기',
          '쪽지함',
          '이용권 구매내역',
        ],
      },
      {
        'header': '멘토 등록',
        'items': ['멘토 등록하기'],
      },
      {
        'header': '안내',
        'items': ['FAQ'],
      },
      {
        'header': '앱 정보',
        'items': ['앱 설정', '약관 및 정책', '현재 앱 버전'],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: menuSections.map((section) {
        return MenteeProfileMenuSection(
          sectionTitle: section['header'],
          items: List<String>.from(section['items']),
          onItemTap: (title) {
            if (title == '멘토 등록하기') {
              // 등록 화면 이동
              NextScreen.iOS(context, MentorRegistrationScreen());
            } else if (title == '로그아웃') {
              ref.read(authControllerProvider.notifier).signOut();
            } else {
              // TODO: 다른 화면 처리
            }
          },
        );
      }).toList(),
    );
  }
}

class MenteeProfileMenuSection extends ConsumerWidget {
  final String sectionTitle;
  final List<String> items;
  final void Function(String title)? onItemTap;

  const MenteeProfileMenuSection({
    super.key,
    required this.sectionTitle,
    required this.items,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
          child: Text(
            sectionTitle,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: themeRef.gray400,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        // 항목 리스트
        ...items.map((title) => ListTile(
              dense: true,
              title: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => onItemTap?.call(title),
            )),
      ],
    );
  }
}

/// 📦 정보박스 위젯
class _InfoBox extends StatelessWidget {
  final String title;
  final String value;

  const _InfoBox({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

/// 📦 요약 항목
class _StatItem extends StatelessWidget {
  final String title;
  final String value;

  const _StatItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey[300],
    );
  }
}

/// **📌 멘티 프로필 헤더 (이름, 관심 직무, 관심 회사)**
///
class MenteeProfileHeader extends ConsumerWidget {
  final Member user;
  final ThemeProviderState theme;

  const MenteeProfileHeader(
      {super.key, required this.user, required this.theme});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final themeRef = ref.watch(themeProvider);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.gray100,
        //  Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 프로필 이미지
          Row(
            children: [
              const SizedBox(width: 16),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: user.mentee?.fileUrl != null &&
                        user.mentee!.fileUrl!.isNotEmpty
                    ? NetworkImage(user.mentee!.fileUrl!)
                    : null,
                child: user.mentee?.fileUrl == null ||
                        user.mentee!.fileUrl!.isEmpty
                    ? const Icon(Icons.person, size: 32, color: Colors.white)
                    : null,
              )
            ],
          ),
          SizedBox(
            height: 16.h,
          ),
          // 🔹 프로필 사진 + 이름 + 수정 버튼
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      user.name ?? "김멘티",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              // 수정 버튼
              TextButton(
                onPressed: () {
                  NextScreen.iOS(
                    context,
                    MentorProfileHeaderEditScreen(
                      mentor: null,
                      user: user,
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),

                  side: BorderSide(
                    color: theme.gray300,
                    // themeRef.gray300,
                  ),
                  //  Colors.grey[300],
                  minimumSize: const Size(40, 30),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                child: const Text("수정",
                    style: TextStyle(fontSize: 12, color: Colors.black)),
              )
            ],
          ),
          const SizedBox(height: 16),

          // 🔹 관심 정보 박스
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("관심회사",
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      SizedBox(height: 4),
                      Text("현대자동차",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("관심직무",
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      SizedBox(height: 4),
                      Text("설비, 제조",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// **📌 북마크 & 요청 개수**
class MenteeProfileStats extends StatelessWidget {
  const MenteeProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text("0건",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("북마크", style: TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
          Column(
            children: [
              Text("0장",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("요청", style: TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

class MenteeProfileStatsBox extends StatelessWidget {
  final ThemeProviderState theme;
  const MenteeProfileStatsBox({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.gray100,
        // Colors.grey[200], // 필요 시 themeRef.gray100 으로 대체 가능
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _StatItem(title: '츄잉챗', value: '1장'),
          _VerticalDivider(),
          _StatItem(title: '쿠폰', value: '0장'),
          _VerticalDivider(),
          _StatItem(title: '쪽지', value: '0건'),
        ],
      ),
    );
  }
}

/// **📌 배너 섹션**
class MenteeProfileBanner extends StatelessWidget {
  const MenteeProfileBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: const Text("배너",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}

/// **📌 메뉴 리스트**
class MenteeProfileMenu extends ConsumerWidget {
  const MenteeProfileMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<String> menuItems = [
      "관심 키워드 설정하기",
      "관심 회사, 직무 설정하기",
      "북마크 멘토 보기",
      "쪽지함",
      "멘토 등록하기",
      "로그아웃",
    ];

    return Container(
      color: Colors.white,
      child: Column(
        children: menuItems.map((menuItem) {
          return ListTile(
            title: Text(menuItem, style: const TextStyle(fontSize: 16)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: 각 메뉴 페이지 이동 로직 추가
              switch (menuItem) {
                case "로그아웃":
                  ref.read(authControllerProvider.notifier).signOut();
                  break;

                case "멘토 등록하기":
                  // NextScreen().push(context, MentorRegistrationScreen());
                  break;
                default:
              }
            },
          );
        }).toList(),
      ),
    );
  }
}
