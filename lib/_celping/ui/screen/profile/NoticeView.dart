import 'package:flutter/material.dart';

class NoticeView extends StatelessWidget {
  final Map<String, dynamic> notice;
  final Function navigation;

  const NoticeView({Key? key, required this.notice, required this.navigation})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(child: buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return AppBar(
      title: const Text('공지사항'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => navigation(),
      ),
    );
  }

  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleSection(),
        Divider(color: const Color(0xFFF5F5F5), thickness: 1),
        _buildContentSection(),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notice['title'],
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E2E2E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            notice['registerDate']
                .split("T")[0]
                .replaceAll('-', '.'), // Format the date
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 19.0),
      child: Text(
        notice['content'],
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }
}
