import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_legacy/_ideation/ui/model/CommentModel.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/comment.dart';
// import '../service/comment_service.dart';
// import '../model/CommentModel.dart';

class CommentScreen extends ConsumerWidget {
  final String questionId;

  const CommentScreen({super.key, required this.questionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentService = CommentService();

    return Scaffold(
      appBar: buildAppBar(),
      body: Column(
        children: [
          Expanded(child: buildCommentSection(commentService)),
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
          onPressed: () {}
          // => Navigator.pop(),
          ),
    );
  }

  // ✅ Firestore에서 댓글 불러오기
  Widget buildCommentSection(CommentService commentService) {
    return FutureBuilder<List<CommentModel>>(
      future: commentService.getComments(questionId),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return Center(child: CircularProgressIndicator());
        var comments = snapshot.data!;
        return ListView.builder(
          itemCount: comments.length,
          itemBuilder: (context, index) {
            return buildCommentItem(comments[index]);
          },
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
                Row(
                  children: [
                    Text(comment.userName,
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(width: 5),
                    Text(comment.userRole,
                        style: TextStyle(color: Colors.blue, fontSize: 12)),
                  ],
                ),
                SizedBox(height: 5),
                Text(comment.content),
                SizedBox(height: 5),
                Text(
                  "${comment.createdAt.hour}시간 전",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                SizedBox(height: 10),
                buildCommentImagePlaceholder(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ 댓글 내 이미지
  Widget buildCommentImagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.only(top: 5),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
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
                    questionId, "사용자", "작성자", commentController.text);
                commentController.clear();
              }
            },
          ),
        ],
      ),
    );
  }
}
