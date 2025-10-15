import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celping/block.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/review/review.dart';
import 'package:lms_app/_celping/ui/screen/profile/BlockProfile.dart';
// import 'package:your_project/services/celping_service.dart';
// import 'package:your_project/widgets/profile_widgets.dart';

const double headerHeight = 250;

class ProfileView extends StatefulWidget {
  final Map<String, dynamic>? routeParams;
  const ProfileView({Key? key, this.routeParams}) : super(key: key);

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool processing = false;
  bool first = true;
  bool sheetState = false;
  bool scrolled = false;
  bool another = false;
  bool updateGallery = false;

  Map<String, dynamic>? userInfo;
  Map<String, dynamic>? celper;
  String currentTab = '기본정보';
  String? reviewComment;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    setState(() => processing = true);
    if (widget.routeParams != null &&
        widget.routeParams!.containsKey('another')) {
      another = true;
    }
    await _getCelper();
    setState(() => processing = false);
  }

  Future<void> _getCelper() async {
    int celperIdx = widget.routeParams?['another']?['idx'] ??
        1; // Replace with user ID logic
    final response =
        await AuthService(apiClient: apiClient).getCelperByIdx(celperIdx);
    // CelpingService.getCelperByIdx(celperIdx);
    if (response != null) {
      setState(() {
        celper = response
            .data['celper']; // Assuming same response format for simplicity
        userInfo = response
            .data['userInfo']; // Assuming same response format for simplicity
      });
    }
  }

  void _onScroll(double offset) {
    setState(() {
      scrolled = offset > 280;
    });
  }

  Future<void> _handleReviewPost() async {
    if (reviewComment?.isEmpty ?? true) return;

    final response = await ReviewService(apiClient: apiClient).postReview({
      // CelpingService.postReview({
      'targetCelperIdx': celper?['idx'],
      'celperIdx': userInfo?['idx'],
      'content': reviewComment,
    });

    if (response != null) {
      setState(() {
        reviewComment = '';
      });
    }
  }

  Future<void> _deleteReview() async {
    final response = await ReviewService(apiClient: apiClient)
        .deleteReviewByIdx(celper?['idx']);
    // final response = await CelpingService.deleteReviewByIdx(celper?['idx']);
    if (response != null) {
      setState(() {
        sheetState = false;
      });
    }
  }

  Future<void> _blockCelper() async {
    final response = await BlockService(apiClient: apiClient).postCelperBlock(
        // final response = await CelpingService.postCelperBlock(
        {'celperIdx': userInfo?['idx'], 'targetCelperIdx': celper?['idx']});
    if (response != null) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: celper == null
                ? Center(child: CircularProgressIndicator())
                : DefaultTabController(
                    length: 3,
                    initialIndex: 0,
                    child: NestedScrollView(
                      headerSliverBuilder: (context, innerBoxIsScrolled) => [
                        SliverAppBar(
                          expandedHeight: headerHeight,
                          floating: false,
                          pinned: true,
                          backgroundColor: Colors.blue,
                          flexibleSpace: FlexibleSpaceBar(
                            title: Text(celper?['name'] ?? ''),
                          ),
                        ),
                      ],
                      body: TabBarView(
                        children: [
                          _buildTabContent('기본정보'),
                          _buildTabContent('갤러리'),
                          _buildTabContent('리뷰'),
                        ],
                      ),
                    ),
                  ),
          ),
          if (currentTab == '기본정보') _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return AppBar(
      title: Text('프로필'),
      backgroundColor: Colors.blue,
      actions: [
        IconButton(
          icon: Icon(Icons.more_vert),
          onPressed: () {
            setState(() => sheetState = true);
          },
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      height: 93,
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: ElevatedButton(
        onPressed: () {
          // Navigate to specific page
        },
        child: Text(
            celper?['idx'] != userInfo?['idx'] ? '이 셀퍼에게 지원요청' : '프로필 정보 수정'),
      ),
    );
  }

  Widget _buildTabContent(String tabName) {
    switch (tabName) {
      case '기본정보':
        return Center(child: Text('기본정보'));
      case '갤러리':
        return Center(child: Text('갤러리'));
      case '리뷰':
        return Center(child: Text('리뷰'));
      default:
        return Center(child: Text('내용 없음'));
    }
  }
}
