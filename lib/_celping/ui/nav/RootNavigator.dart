import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_app/_celping/ui/screen/login/FindPassword.dart';
import 'package:lms_app/_celping/ui/screen/login/InputIDPW.dart';
import 'package:lms_app/_celping/ui/screen/login/InputProfile.dart';
import 'package:lms_app/_celping/ui/screen/login/SelectActivity.dart';
import 'package:lms_app/_celping/ui/screen/login/Terms.dart';
import 'package:lms_app/_celping/ui/screen/tutorial/CelpingModeTutorial.dart';
import 'package:lms_app/_celping/ui/screen/tutorial/Tutorial.dart';
import 'package:lms_app/core/home.dart';
import 'package:lms_app/screens/auth/login.dart';
// import 'home.dart'; // 각 페이지에 해당하는 파일을 import
// import 'login.dart';
// import 'terms.dart';
// import 'input_id_pw.dart';
// import 'input_profile.dart';
// import 'select_activity.dart';
// import 'find_password.dart';
// import 'celping_intro.dart';
// import 'celper_promise.dart';
// import 'modify_default_info.dart';
// import 'modify_favorite.dart';
// import 'modify_profile_info.dart';
// import 'follow.dart';
// import 'profile_view.dart';
// import 'activity.dart';
// import 'notice.dart';
// import 'notice_view.dart';
// import 'terms_view.dart';
// import 'company_info.dart';
// import 'log_history_view.dart';
// import 'template.dart';
// import 'template_detail_view.dart';
// import 'modify_template.dart';
// import 'celping_setting.dart';
// import 'point_management_view.dart';
// import 'celping_request_form.dart';
// import 'my_celping.dart';
// import 'my_req_detail.dart';
// import 'complete_request_form.dart';
// import 'celping_direct_request.dart';
// import 'celping_new_direct_request.dart';
// import 'view_home_quick_celping.dart';
// import 'view_guide.dart';
// import 'view_banner_component_detail.dart';
// import 'view_life_story.dart';
// import 'profile_tab.dart';
// import 'account_web_view.dart';
// import 'cert_name_web_view.dart';
// import 'tutorial.dart';
// import 'celping_mode_tutorial.dart';
// import 'locale_map.dart';
// import 'chat_img_detail.dart';
// import 'certification_camera.dart';
// import 'celper_message_note.dart';
// import 'profile_celper_message_note.dart';
// import 'volunteer_cert_view.dart';
// import 'stt_test.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    // 홈 화면
    GoRoute(
      path: '/',
      name: 'Home',
      builder: (context, state) => Home(),
    ),
//     // 로그인 관련
    GoRoute(
      path: '/login',
      name: 'Login',
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      path: '/terms',
      name: 'Terms',
      builder: (context, state) => TermsScreen(),
    ),
    GoRoute(
      path: '/input-id-pw',
      name: 'InputIDPW',
      builder: (context, state) {
        final checkAdvertiseStr = state.uri.queryParameters['checkAdvertise'];
        final checkAdvertise = checkAdvertiseStr == 'true';
        return InputIDPW(checkAdvertise: checkAdvertise);
      },
      // builder: (context, state) => InputIDPW(),
    ),
    GoRoute(
      path: '/input-profile',
      name: 'InputProfile',
      builder: (context, state) {
        final name = state.uri.queryParameters['name'] ?? '';
        final email = state.uri.queryParameters['email'] ?? '';
        final password = state.uri.queryParameters['password'] ?? '';
        final checkAdvertise =
            state.uri.queryParameters['checkAdvertise'] == 'true';

        return InputProfile(
          name: name,
          email: email,
          password: password,
          checkAdvertise: checkAdvertise,
        );
      },
    ),

    GoRoute(
      path: '/select-activity',
      name: 'SelectActivity',
      builder: (context, state) => SelectActivity(),
    ),
    GoRoute(
      path: '/find-password',
      name: 'FindPassword',
      builder: (context, state) => FindPassword(),
    ),
//     GoRoute(
//       path: '/celping-intro',
//       name: 'CelpingIntro',
//       builder: (context, state) => CelpingIntro(),
//     ),
//     GoRoute(
//       path: '/celper-promise',
//       name: 'CelperPromise',
//       builder: (context, state) => CelperPromise(),
//     ),
//     // 프로필 관련
//     GoRoute(
//       path: '/modify-default-info',
//       name: 'ModifyDefaultInfo',
//       builder: (context, state) => ModifyDefaultInfo(),
//     ),
//     GoRoute(
//       path: '/modify-favorite',
//       name: 'ModifyFavorite',
//       builder: (context, state) => ModifyFavorite(),
//     ),
//     GoRoute(
//       path: '/modify-profile-info',
//       name: 'ModifyProfileInfo',
//       builder: (context, state) => ModifyProfileInfo(),
//     ),
//     GoRoute(
//       path: '/follow',
//       name: 'Follow',
//       builder: (context, state) => Follow(),
//     ),
//     GoRoute(
//       path: '/profile-view',
//       name: 'ProfileView',
//       builder: (context, state) => ProfileView(),
//     ),
//     // 그 외 추가 라우팅
//     GoRoute(
//       path: '/activity',
//       name: 'Activity',
//       builder: (context, state) => Activity(),
//     ),
//     GoRoute(
//       path: '/notice',
//       name: 'Notice',
//       builder: (context, state) => Notice(),
//     ),
//     GoRoute(
//       path: '/notice-view',
//       name: 'NoticeView',
//       builder: (context, state) => NoticeView(),
//     ),
    GoRoute(
      path: '/tutorial',
      name: 'Tutorial',
      builder: (context, state) => TutorialScreen(),
    ),
    GoRoute(
      path: '/celping-mode-tutorial',
      name: 'CelpingModeTutorial',
      builder: (context, state) => CelpingModeTutorial(),
    ),
//     // 추가적으로 필요한 모든 경로를 설정합니다.
  ],
);
