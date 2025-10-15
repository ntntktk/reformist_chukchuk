import 'package:flutter/material.dart';
// import 'package:your_app/services/celping_service.dart';

class TermsView extends StatefulWidget {
  final Map<String, dynamic> term;

  const TermsView({Key? key, required this.term}) : super(key: key);

  @override
  _TermsViewState createState() => _TermsViewState();
}

class _TermsViewState extends State<TermsView> {
  // final CelpingService _celpingService = CelpingService();

  @override
  void initState() {
    super.initState();
    // Use this area for additional initialization if required
    print('Terms View === ${widget.term}');
  }

  @override
  void dispose() {
    super.dispose();
  }

  // UI Body separated for readability
  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.term['title'] == '개인정보 처리방침' ? '개인정보 처리방침' : '이용약관',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4.0),
              Text(
                widget.term['pronunciation'] ?? '',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        const Divider(color: Color(0xFFF5F5F5), thickness: 1.0),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            widget.term['content'] ?? '',
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.term['title'] == '개인정보 처리방침' ? '개인정보 처리방침' : '이용약관',
            style: const TextStyle(fontSize: 18),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SingleChildScrollView(
          child: buildBody(),
        ),
      ),
    );
  }
}
