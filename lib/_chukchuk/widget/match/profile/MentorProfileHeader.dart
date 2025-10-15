import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/supabase/model/mentor.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:nb_utils/nb_utils.dart';

class CCMentorProfileEditHeader extends ConsumerWidget {
  final Member? user;
  final Mentor? mentor;
  const CCMentorProfileEditHeader(
      {super.key, required this.user, required this.mentor});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      color: themeRef.whiteColor,
      height: 200 + 80,
      child: Stack(
        children: [
          Positioned(
              child: Container(
            height: 80,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  themeRef.secondary200.withValues(
                    // opacity: 0.2
                    alpha: .2,
                  ),
                  Colors.white
                ], // 초록색 그라데이션
              ),
            ),
          )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 32,
              ),

              /// 🔹 프로필 기본 정보
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// 🔹 프로필 이미지

                  const SizedBox(width: 24),

                  /// 🔹 멘토 이름 및 정보
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundImage: NetworkImage(mentor?.fileUrl ?? ""),
                        ),
                        const SizedBox(height: 16),

                        /// 🔹 닉네임 + 인증 마크
                        Row(
                          children: [
                            Text(
                              mentor?.name ?? "고멘토",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            SvgPicture.asset('assets/images/ic_badge.svg',
                                width: 16, height: 16),
                            // Icon(Icons.verified,
                            //     size: 18, color: Colors.blue),
                          ],
                        ),
                        const SizedBox(height: 4),

                        /// 🔹 소속 및 경력
                        Text(
                          "@${mentor?.careers?.firstOrNull?.name ?? "이오컴퍼니"} · ",
                          // "@${mentor?.company ?? "이오컴퍼니"} · ${mentor?.jobTitle ?? "인사"}",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          // TODO: CC 경력 계산 로직 필요
                          "주니어 (${mentor?.careers?.firstOrNull?.endDate?.difference(mentor?.careers?.firstOrNull?.startDate ?? DateTime.now()) ?? "1-3"}년차)",
                          // "주니어 (${mentor?.experience ?? "1-3"}년차)",
                          style:
                              TextStyle(fontSize: 12, color: themeRef.gray300),
                        ),
                      ],
                    ),
                  ),

                  /// 🔹 최신 접속 정보
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SvgPicture.asset(
                        'assets/images/ic_bookmark.svg',
                        width: 20,
                        height: 20,
                      ).onTap(() {
                        // 즐겨찾기 클릭
                      }),
                      SizedBox(
                        height: 16,
                      ),
                      Text(
                        "1일 전 접속",
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 24,
                  )
                ],
              ),
              const SizedBox(height: 16),

              /// 🔹 매칭 확률 박스
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: themeRef.whiteColor,
                  //  Colors.green[100], // 연한 초록색 배경
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: themeRef.gray100),
                ),
                child: Row(
                  children: [
                    /// 🔹 확률 텍스트 (강조)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: themeRef.secondary300,
                        // Colors.green[600],
                        border: Border.all(color: themeRef.secondary300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "69%",
                        style: TextStyle(
                            color: themeRef.blackColor,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        "원하는 정보를 얻을 수 있는 확률이 높아요",
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ),
                    const Icon(Icons.info_outline,
                        size: 16, color: Colors.grey),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
