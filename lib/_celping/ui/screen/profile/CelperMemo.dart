// import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/follow/follow.dart';
// import 'package:provider/provider.dart';
// import 'memo_service.dart'; // deleteCelperMemo, getCelperMemo, getFollowCheck, postCelperMemo 함수 포함

class CelperMemo extends StatefulWidget {
  final dynamic route;
  final dynamic navigation;

  CelperMemo({required this.route, required this.navigation});

  @override
  _CelperMemoState createState() => _CelperMemoState();
}

class _CelperMemoState extends State<CelperMemo> {
  late dynamic userInfo;
  bool last = false;
  int page = 0;
  final int size = 20;

  late dynamic celper;
  int? celperFollowIdx;
  List<dynamic> memoList = [];
  String content = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initData();
    });
  }

  Future<void> initData() async {
    celper = widget.route['params']['celper'];
    userInfo = {};
    // Provider.of<UserInfoProvider>(context, listen: false).userInfo;

    final followCheckRes = await FollowService(apiClient: apiClient)
        .getFollowCheck(userInfo['idx'], celper['idx']);
    // MemoService.getFollowCheck(userInfo['idx'], celper['idx']);
    celperFollowIdx = followCheckRes?.data['content'][0]['idx'];

    final memoRes = await FollowService(apiClient: apiClient)
        .getCelperMemo(size, 0, null, celperFollowIdx!);
    // MemoService.getCelperMemo(size, 0, null, celperFollowIdx!);
    setState(() {
      page = memoRes?.data['number'];
      last = memoRes?.data['last'];
      memoList = memoRes?.data['content'];
    });
  }

  Future<void> moreData() async {
    if (last) return;

    final memoRes = await FollowService(apiClient: apiClient)
        .getCelperMemo(size, page + 1, null, celperFollowIdx!);
    // MemoService.getCelperMemo(size, page + 1, null, celperFollowIdx!);
    setState(() {
      page = memoRes?.data['number'];
      last = memoRes?.data['last'];
      memoList.addAll(memoRes?.data['content']);
    });
  }

  Future<void> addMemo() async {
    if (content.isEmpty) return;

    await FollowService(apiClient: apiClient)
        .postCelperMemo(celperFollowIdx!, content);
    // MemoService.postCelperMemo(celperFollowIdx!, content);
    await initData();
    setState(() {
      content = '';
    });
    FocusScope.of(context).unfocus();
  }

  Future<void> deleteMemo(int memoIdx) async {
    await FollowService(apiClient: apiClient)
        .deleteCelperMemo(celperFollowIdx!, memoIdx);
    // MemoService.deleteCelperMemo(celperFollowIdx!, memoIdx);
    await initData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // KeyboardAvoidingView(
        // behavior: Platform.isIOS ? ScrollBehavior() : null,
        child: SafeArea(
          child: Column(
            children: [
              buildHeader(),
              buildBody(),
              buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    final width = MediaQuery.of(context).size.width / 360;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.0 * width),
      color: Colors.blue,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => widget.navigation.pop(),
          ),
          Text(
            '셀퍼 메모',
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(width: 24 * width),
        ],
      ),
    );
  }

  Widget buildBody() {
    return Expanded(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.all(10),
        child: memoList.isEmpty
            ? Center(
                child: Text(
                  '메모가 없습니다.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
            : ListView.builder(
                itemCount: memoList.length,
                itemBuilder: (context, index) {
                  final memo = memoList[index];
                  return buildMemoRow(memo);
                },
                // onEndReached: moreData,
                // onEndReachedThreshold: 0.1,
              ),
      ),
    );
  }

  Widget buildMemoRow(dynamic memo) {
    final width = MediaQuery.of(context).size.width / 360;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.tag, size: 12 * width, color: Colors.grey),
              SizedBox(width: 10),
              Text(memo['content'],
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              // primary: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('메모 삭제'),
                  content: Text('해당 메모를 삭제하시겠습니까?'),
                  actions: [
                    TextButton(
                      onPressed: () async {
                        await deleteMemo(memo['idx']);
                        Navigator.pop(context);
                      },
                      child: Text('확인'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('취소'),
                    ),
                  ],
                ),
              );
            },
            child: Text(
              '삭제',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFooter() {
    return Container(
      color: Colors.blue,
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => content = value),
              controller: TextEditingController(text: content),
              maxLines: null,
              decoration: InputDecoration(
                hintText: '메모 입력',
                filled: true,
                fillColor: Colors.white,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          SizedBox(width: 10),
          IconButton(
            icon: Icon(Icons.add_circle, size: 40),
            color: Colors.blue,
            onPressed: addMemo,
          ),
        ],
      ),
    );
  }
}
