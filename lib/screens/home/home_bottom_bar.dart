import 'package:easy_localization/easy_localization.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lms_app/screens/home/home_view.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

// Bottom Tabs with SVG Assets
// const Map<int, List> homeTabs = {
//   0: ['home', 'assets/images/home.svg'],
//   1: ['search', 'assets/images/search.svg'],
//   2: ['celping', 'assets/images/celping.svg'],
//   3: ['chat', 'assets/images/chat.svg'],
//   4: ['profile', 'assets/images/profile.svg'],
// };

const Map<int, List> homeTabs = {
  0: ['홈', 'assets/images/home.svg'], // Home
  1: ['검색', 'assets/images/search.svg'], // Search
  2: ['셀핑', 'assets/images/celping.svg'], // Celping
  3: ['채팅', 'assets/images/chat.svg'], // Chat
  4: ['프로필', 'assets/images/profile.svg'], // Profile
};

final navBarIndexProvider = StateProvider<int>((ref) => 0);

class BottomBar extends ConsumerWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navBarIndexProvider);
    final isDarkMode = ref.watch(themeProvider).isDarkMode;

    return SalomonBottomBar(
      curve: Curves.easeIn,
      currentIndex: currentIndex,
      margin: const EdgeInsets.all(12),
      selectedItemColor:
          isDarkMode ? Colors.white : Theme.of(context).primaryColor,
      onTap: (int index) {
        ref.read(navBarIndexProvider.notifier).state = index;
        ref.read(navBarIndexProvider.notifier).state = index;
        if (_shouldAnimate(currentIndex, index)) {
          ref.read(homeTabControllerProvider.notifier).state.animateToPage(
              index,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeIn);
        } else {
          ref.read(homeTabControllerProvider.notifier).state.jumpToPage(index);
        }
      },
      items: homeTabs.entries.map((entry) {
        return SalomonBottomBarItem(
          icon: SvgPicture.asset(
            entry.value[1], // SVG path
            colorFilter: ColorFilter.mode(
              currentIndex == entry.key
                  ? (isDarkMode ? Colors.white : Theme.of(context).primaryColor)
                  : Colors.grey,
              BlendMode.srcIn,
            ),
            width: 24.0,
            height: 24.0,
          ),
          title: Text(
            entry.value[0],
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ).tr(),
        );
      }).toList(),
    );
  }

  bool _shouldAnimate(int currentIndex, int newIndex) {
    int dif = currentIndex - newIndex;
    if (dif > 1 || dif < -1) {
      return false;
    } else {
      return true;
    }
  }
}

// // Bottom Tabs
// const Map<int, List> homeTabs = {
//   1: ['home', FeatherIcons.home],
//   2: ['search', FeatherIcons.search],
//   3: ['my-courses', 'assets/images/celping.svg'],
//   // 3: ['my-courses', FeatherIcons.book],
//   4: ['profile', FeatherIcons.user],
// };

// final navBarIndexProvider = StateProvider<int>((ref) => 0);

// class BottomBar extends ConsumerWidget {
//   const BottomBar({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentIndex = ref.watch(navBarIndexProvider);
//     final isDarkMode = ref.watch(themeProvider).isDarkMode;
//     return SalomonBottomBar(
//         curve: Curves.easeIn,
//         currentIndex: currentIndex,
//         margin: const EdgeInsets.all(12),
//         selectedItemColor:
//             isDarkMode ? Colors.white : Theme.of(context).primaryColor,
//         onTap: (int index) {
//           ref.read(navBarIndexProvider.notifier).state = index;
//           if (_shouldAnimate(currentIndex, index)) {
//             ref.read(homeTabControllerProvider.notifier).state.animateToPage(
//                 index,
//                 duration: const Duration(milliseconds: 250),
//                 curve: Curves.easeIn);
//           } else {
//             ref
//                 .read(homeTabControllerProvider.notifier)
//                 .state
//                 .jumpToPage(index);
//           }
//         },
//         items: homeTabs.entries.map((e) {
//           final isSvg = e.value[1] is String; // Check if it's an SVG path
//           return SalomonBottomBarItem(
//             icon: isSvg
//                 ? SvgPicture.asset(
//                     e.value[1],
//                     // entry.value[1] as String,
//                     colorFilter: ColorFilter.mode(
//                         currentIndex == e.key
//                             ? (isDarkMode
//                                 ? Colors.white
//                                 : Theme.of(context).primaryColor)
//                             : Colors.grey,
//                         BlendMode.srcIn),
//                     // currentIndex == e.key
//                     // // entry.key

//                     //     ? (isDarkMode
//                     //         ? Colors.white
//                     //         : Theme.of(context).primaryColor)
//                     //     : Colors.grey,
//                     width: 24.0,
//                     height: 24.0,
//                   )
//                 : Icon(e.value[1],
//                     color: isDarkMode
//                         ? Colors.white
//                         : Theme.of(context).primaryColor),
//             // Icon(e.value[1]),
//             title: Text(
//               e.value[0],
//               style: Theme.of(context)
//                   .textTheme
//                   .bodyMedium
//                   ?.copyWith(fontWeight: FontWeight.w600),
//             ).tr(),
//           );
//         }).toList());
//   }

//   bool _shouldAnimate(int currentIndex, int newIndex) {
//     int dif = currentIndex - newIndex;
//     if (dif > 1 || dif < -1) {
//       return false;
//     } else {
//       return true;
//     }
//   }
// }
