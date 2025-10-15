import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_legacy/_ideation/ui/model/CommentModel.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/comment.dart';
// import '../service/comment_service.dart';
// import '../model/CommentModel.dart';

class QuestionDetailScreen extends ConsumerWidget {
  final String questionId;
  final String title;
  final String content;
  final int likes;
  final int commentsCount;

  const QuestionDetailScreen({
    super.key,
    required this.questionId,
    required this.title,
    required this.content,
    required this.likes,
    required this.commentsCount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentService = CommentService();

    return Scaffold(
      appBar: buildAppBar(),
      body: Column(
        children: [
          Expanded(child: buildBody(commentService)),
          buildCommentInput(commentService),
        ],
      ),
    );
  }

  // ✅ 상단 앱 바
  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {},
      ),
    );
  }

  // ✅ 본문 및 댓글 목록
  Widget buildBody(CommentService commentService) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildQuestionContent(),
          buildActionButtons(),
          buildCommentSection(commentService),
        ],
      ),
    );
  }

  // ✅ 질문 내용
  Widget buildQuestionContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Chip(label: Text("자기계발")),
              SizedBox(width: 10),
              Chip(label: Text("이직")),
            ],
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text("귀염수다 · 13시간 전"),
          SizedBox(height: 20),
          Text(content, style: TextStyle(fontSize: 16)),
          SizedBox(height: 20),
          buildImageGallery(),
        ],
      ),
    );
  }

  // ✅ 이미지 갤러리
  Widget buildImageGallery() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (index) => buildImagePlaceholder()),
    );
  }

  Widget buildImagePlaceholder() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  // ✅ 액션 버튼 (좋아요 & 댓글 수)
  Widget buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.thumb_up),
            label: Text("나도 궁금해요"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          ),
          Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 5),
              Text("$likes"),
              SizedBox(width: 20),
              Icon(Icons.chat_bubble_outline),
              SizedBox(width: 5),
              Text("$commentsCount"),
            ],
          ),
        ],
      ),
    );
  }

  // ✅ Firestore에서 댓글 불러오기
  Widget buildCommentSection(CommentService commentService) {
    return FutureBuilder<List<CommentModel>>(
      future: commentService.getComments(questionId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return CircularProgressIndicator();
        var comments = snapshot.data!;
        return Column(
          children:
              comments.map((comment) => buildCommentItem(comment)).toList(),
        );
      },
    );
  }

  // ✅ 개별 댓글 아이템
  Widget buildCommentItem(CommentModel comment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(backgroundColor: Colors.grey),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(comment.userName,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text(comment.content),
                SizedBox(height: 5),
                Text(
                  "${comment.createdAt.hour}시간 전",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ 댓글 입력창
  Widget buildCommentInput(CommentService commentService) {
    TextEditingController commentController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: commentController,
              decoration: InputDecoration(
                hintText: "댓글을 입력해주세요.",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send, color: Colors.blue),
            onPressed: () {
              if (commentController.text.isNotEmpty) {
                commentService.addComment(
                  questionId,
                  "사용자",
                  "질문자",
                  commentController.text,
                );
                commentController.clear();
              }
            },
          ),
        ],
      ),
    );
  }
}
