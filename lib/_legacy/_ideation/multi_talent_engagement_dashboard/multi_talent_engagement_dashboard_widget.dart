import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';

// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'multi_talent_engagement_dashboard_model.dart';
export 'multi_talent_engagement_dashboard_model.dart';

class MultiTalentEngagementDashboardWidget extends StatefulWidget {
  const MultiTalentEngagementDashboardWidget({super.key});

  @override
  State<MultiTalentEngagementDashboardWidget> createState() =>
      _MultiTalentEngagementDashboardWidgetState();
}

class _MultiTalentEngagementDashboardWidgetState
    extends State<MultiTalentEngagementDashboardWidget> {
  late MultiTalentEngagementDashboardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MultiTalentEngagementDashboardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.transparent,
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
            child: buildBody(context), // 분리된 buildBody 함수 호출
          ),
        ),
      ),
    );
  }

  /// 전체 화면 구성 위젯
  Widget buildBody(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        buildSummaryCards(context), // 상단 요약 카드 섹션
        buildInterestSection(context), // 재능별 관심도 섹션
        buildPortfolioSection(context), // 인기 포트폴리오 섹션
      ].divide(SizedBox(height: 24.0)),
    );
  }

  /// 상단 요약 카드 섹션
  Widget buildSummaryCards(BuildContext context) {
    return Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Container(
                // 첫 번째 카드
                width: 200.0,
                height: 120.0 + 52,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: buildCardContent(
                    context, '인기 재능', '디자인 45%', '전주 대비 5% 상승'),
              ),
            ),
            SizedBox(width: 16.0),
            Expanded(
              child: Container(
                // 두 번째 카드
                width: 200.0,
                height: 120.0 + 52,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child:
                    buildCardContent(context, '실시간 방문자', '2,547명', '현재 활성 사용자'),
              ),
            ),
            SizedBox(width: 16.0),
            Expanded(
              child: Container(
                // 세 번째 카드
                width: 200.0,
                height: 120.0 + 52,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: buildCardContent(
                    context, '탭 전환 횟수', '8,392회', '일일 평균 대비 12% 증가'),
              ),
            ),
          ],
        )

        // Row(
        //   mainAxisSize: MainAxisSize.max,
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     buildSummaryCard(context, '인기 재능', '디자인 45%', '전주 대비 5% 상승',
        //         FlutterFlowTheme.of(context).primary),
        //     buildSummaryCard(context, '실시간 방문자', '2,547명', '현재 활성 사용자',
        //         FlutterFlowTheme.of(context).secondary),
        //     buildSummaryCard(context, '탭 전환 횟수', '8,392회', '일일 평균 대비 12% 증가',
        //         FlutterFlowTheme.of(context).tertiary),
        //   ].divide(SizedBox(width: 16.0)),
        // ),
        );
  }

  Widget buildCardContent(
      BuildContext context, String title, String value, String description) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Inter Tight',
                  letterSpacing: 0.0,
                ),
          ),
          Text(
            value,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).primary,
                  letterSpacing: 0.0,
                ),
          ),
          Text(
            description,
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  fontFamily: 'Inter',
                  color: FlutterFlowTheme.of(context).success,
                  letterSpacing: 0.0,
                ),
          ),
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }

  /// 요약 카드 위젯
  Widget buildSummaryCard(BuildContext context, String title, String value,
      String description, Color valueColor) {
    return Container(
      width: 200.0,
      height: 120.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'Inter Tight',
                    letterSpacing: 0.0,
                  ),
            ),
            Text(
              value,
              style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: 'Inter',
                    color: valueColor,
                    letterSpacing: 0.0,
                  ),
            ),
            Text(
              description,
              style: FlutterFlowTheme.of(context).labelSmall.override(
                    fontFamily: 'Inter',
                    color: FlutterFlowTheme.of(context).success,
                    letterSpacing: 0.0,
                  ),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }

  /// 재능별 관심도 섹션
  Widget buildInterestSection(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '재능별 관심도',
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Inter Tight',
                      letterSpacing: 0.0,
                    ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  buildInterestBar(context, '디자인', 0.45,
                      FlutterFlowTheme.of(context).primary),
                  buildInterestBar(context, '개발', 0.30,
                      FlutterFlowTheme.of(context).secondary),
                  buildInterestBar(context, '음악', 0.25,
                      FlutterFlowTheme.of(context).tertiary),
                ].divide(SizedBox(width: 24.0)),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }

  /// 재능별 관심도 막대 그래프
  Widget buildInterestBar(
      BuildContext context, String title, double ratio, Color color) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Inter',
                  letterSpacing: 0.0,
                ),
          ),
          Container(
            width: MediaQuery.sizeOf(context).width * ratio,
            height: 8.0,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }

  /// 인기 포트폴리오 섹션
  Widget buildPortfolioSection(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '인기 포트폴리오',
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Inter Tight',
                      letterSpacing: 0.0,
                    ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildPortfolioItem(context, 'UI/UX 디자인 포트폴리오', '1,234 views'),
                  buildPortfolioItem(context, '웹 개발 프로젝트', '987 views'),
                  buildPortfolioItem(context, '브랜딩 디자인', '756 views'),
                ].divide(SizedBox(height: 12.0)),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }

  /// 인기 포트폴리오 항목
  Widget buildPortfolioItem(BuildContext context, String title, String views) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter',
                letterSpacing: 0.0,
              ),
        ),
        Text(
          views,
          style: FlutterFlowTheme.of(context).labelMedium.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).primary,
                letterSpacing: 0.0,
              ),
        ),
      ],
    );
  }
}

// class MultiTalentEngagementDashboardWidget extends StatefulWidget {
//   /// 대시보드 상단: 화면 상단에 "인기 재능 순위", "실시간 방문자 수", "탭 전환 횟수" 등이 요약된 카드형 통계 표시.
//   ///
//   /// 예: "디자인: 45%, 개발: 30%, 음악: 25%".
//   /// 그래프 섹션: 하단 중앙에 시간대별 관심도 그래프가 위치하며, 방문자 관심 패턴을 라인 그래프로 표현.
//   ///
//   /// 탭별 히트맵: 각 탭의 클릭 수와 머무른 시간 데이터를 시각화한 히트맵이 오른쪽에 표시.
//   ///
//   /// 인게이지먼트 순위: 화면 좌측에는 재능별 관심도 순위를 바 형태의 리스트로 표시.
//   ///
//   /// 포트폴리오 카드 분석: 하단에는 가장 많이 조회된 포트폴리오 카드와 그 클릭 횟수를 목록으로 나열.
//   ///
//   /// 실시간 알림 창: 화면 우측 상단에 새로운 메시지, 좋아요, 클릭 발생 시 실시간으로 표시되는 알림 창.
//   ///
//   /// 추천 전략 섹션: 화면 하단에는 "현재 가장 인기 있는 재능: 디자인. 추가 포트폴리오 업로드 추천"과 같은 데이터 기반 전략 팁이
//   /// 표시.
//   ///
//   /// 탭 전환 트래커: 화면 상단에 위치한 탭 별 전환 수를 색상 코드(예: 빨강=높음, 파랑=낮음)로 표시.
//   const MultiTalentEngagementDashboardWidget({super.key});

//   @override
//   State<MultiTalentEngagementDashboardWidget> createState() =>
//       _MultiTalentEngagementDashboardWidgetState();
// }

// class _MultiTalentEngagementDashboardWidgetState
//     extends State<MultiTalentEngagementDashboardWidget> {
//   late MultiTalentEngagementDashboardModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => MultiTalentEngagementDashboardModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: Colors.transparent,
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Padding(
//                       padding: EdgeInsetsDirectional.fromSTEB(
//                           16.0, 16.0, 16.0, 16.0),
//                       child: Container(
//                         width: 200.0,
//                         height: 120.0,
//                         decoration: BoxDecoration(
//                           color:
//                               FlutterFlowTheme.of(context).secondaryBackground,
//                           borderRadius: BorderRadius.circular(12.0),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 '인기 재능',
//                                 style: FlutterFlowTheme.of(context)
//                                     .headlineSmall
//                                     .override(
//                                       fontFamily: 'Inter Tight',
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '디자인 45%',
//                                 style: FlutterFlowTheme.of(context)
//                                     .bodyLarge
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color:
//                                           FlutterFlowTheme.of(context).primary,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '전주 대비 5% 상승',
//                                 style: FlutterFlowTheme.of(context)
//                                     .labelSmall
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color:
//                                           FlutterFlowTheme.of(context).success,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                             ].divide(SizedBox(height: 8.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsetsDirectional.fromSTEB(
//                           16.0, 16.0, 16.0, 16.0),
//                       child: Container(
//                         width: 200.0,
//                         height: 120.0,
//                         decoration: BoxDecoration(
//                           color:
//                               FlutterFlowTheme.of(context).secondaryBackground,
//                           borderRadius: BorderRadius.circular(12.0),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 '실시간 방문자',
//                                 style: FlutterFlowTheme.of(context)
//                                     .headlineSmall
//                                     .override(
//                                       fontFamily: 'Inter Tight',
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '2,547명',
//                                 style: FlutterFlowTheme.of(context)
//                                     .bodyLarge
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color: FlutterFlowTheme.of(context)
//                                           .secondary,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '현재 활성 사용자',
//                                 style: FlutterFlowTheme.of(context)
//                                     .labelSmall
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color: FlutterFlowTheme.of(context)
//                                           .secondaryText,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                             ].divide(SizedBox(height: 8.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsetsDirectional.fromSTEB(
//                           16.0, 16.0, 16.0, 16.0),
//                       child: Container(
//                         width: 200.0,
//                         height: 120.0,
//                         decoration: BoxDecoration(
//                           color:
//                               FlutterFlowTheme.of(context).secondaryBackground,
//                           borderRadius: BorderRadius.circular(12.0),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 '탭 전환 횟수',
//                                 style: FlutterFlowTheme.of(context)
//                                     .headlineSmall
//                                     .override(
//                                       fontFamily: 'Inter Tight',
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '8,392회',
//                                 style: FlutterFlowTheme.of(context)
//                                     .bodyLarge
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color:
//                                           FlutterFlowTheme.of(context).tertiary,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                               Text(
//                                 '일일 평균 대비 12% 증가',
//                                 style: FlutterFlowTheme.of(context)
//                                     .labelSmall
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       color:
//                                           FlutterFlowTheme.of(context).warning,
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                             ].divide(SizedBox(height: 8.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ].divide(SizedBox(width: 16.0)),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).secondaryBackground,
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.0),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           '재능별 관심도',
//                           style: FlutterFlowTheme.of(context)
//                               .headlineSmall
//                               .override(
//                                 fontFamily: 'Inter Tight',
//                                 letterSpacing: 0.0,
//                               ),
//                         ),
//                         Row(
//                           mainAxisSize: MainAxisSize.max,
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Text(
//                                     '디자인',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Container(
//                                     width:
//                                         MediaQuery.sizeOf(context).width * 0.45,
//                                     height: 8.0,
//                                     decoration: BoxDecoration(
//                                       color:
//                                           FlutterFlowTheme.of(context).primary,
//                                       borderRadius: BorderRadius.circular(4.0),
//                                     ),
//                                   ),
//                                 ].divide(SizedBox(height: 8.0)),
//                               ),
//                             ),
//                             Expanded(
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Text(
//                                     '개발',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Container(
//                                     width:
//                                         MediaQuery.sizeOf(context).width * 0.3,
//                                     height: 8.0,
//                                     decoration: BoxDecoration(
//                                       color: FlutterFlowTheme.of(context)
//                                           .secondary,
//                                       borderRadius: BorderRadius.circular(4.0),
//                                     ),
//                                   ),
//                                 ].divide(SizedBox(height: 8.0)),
//                               ),
//                             ),
//                             Expanded(
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Text(
//                                     '음악',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                         ),
//                                   ),
//                                   Container(
//                                     width:
//                                         MediaQuery.sizeOf(context).width * 0.25,
//                                     height: 8.0,
//                                     decoration: BoxDecoration(
//                                       color:
//                                           FlutterFlowTheme.of(context).tertiary,
//                                       borderRadius: BorderRadius.circular(4.0),
//                                     ),
//                                   ),
//                                 ].divide(SizedBox(height: 8.0)),
//                               ),
//                             ),
//                           ].divide(SizedBox(width: 24.0)),
//                         ),
//                       ].divide(SizedBox(height: 16.0)),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).secondaryBackground,
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.0),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           '인기 포트폴리오',
//                           style: FlutterFlowTheme.of(context)
//                               .headlineSmall
//                               .override(
//                                 fontFamily: 'Inter Tight',
//                                 letterSpacing: 0.0,
//                               ),
//                         ),
//                         Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   'UI/UX 디자인 포트폴리오',
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                                 Text(
//                                   '1,234 views',
//                                   style: FlutterFlowTheme.of(context)
//                                       .labelMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primary,
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   '웹 개발 프로젝트',
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                                 Text(
//                                   '987 views',
//                                   style: FlutterFlowTheme.of(context)
//                                       .labelMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primary,
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   '브랜딩 디자인',
//                                   style: FlutterFlowTheme.of(context)
//                                       .bodyMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                                 Text(
//                                   '756 views',
//                                   style: FlutterFlowTheme.of(context)
//                                       .labelMedium
//                                       .override(
//                                         fontFamily: 'Inter',
//                                         color: FlutterFlowTheme.of(context)
//                                             .primary,
//                                         letterSpacing: 0.0,
//                                       ),
//                                 ),
//                               ],
//                             ),
//                           ].divide(SizedBox(height: 12.0)),
//                         ),
//                       ].divide(SizedBox(height: 16.0)),
//                     ),
//                   ),
//                 ),
//               ),
//             ].divide(SizedBox(height: 24.0)),
//           ),
//         ),
//       ),
//     );
//   }
// }
