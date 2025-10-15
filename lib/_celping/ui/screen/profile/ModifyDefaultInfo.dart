import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celper/celper.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:provider/provider.dart';
// import 'package:your_app/services/celper_service.dart';
// import 'package:your_app/models/celper.dart';

class ModifyDefaultInfo extends StatefulWidget {
  // TODO: CP 셀퍼 모델 추가
  // final Celper celper;

  ModifyDefaultInfo(
      // {
      // required this.celper,
      // }
      );

  @override
  _ModifyDefaultInfoState createState() => _ModifyDefaultInfoState();
}

class _ModifyDefaultInfoState extends State<ModifyDefaultInfo> {
  late TextEditingController _nameController;
  // late Celper _celper;

  @override
  void initState() {
    super.initState();
    // _celper = widget.celper;
    _nameController = TextEditingController(
        // text: _celper.name,
        );
  }

  Future<void> _updateComplete() async {
    // if (_celper.name != _nameController.text) {
    //   // final celperService = Provider.of<CelperService>(context, listen: false);
    //   try {
    //     final updatedCelper =
    //         await AuthService(apiClient: apiClient).putCelperInfoByIdx(
    //       // celperService.updateCelperInfoByIdx(
    //       _celper.id,
    //       {'name': _nameController.text},
    //     );
    //     setState(() {
    //       _celper = updatedCelper;
    //     });
    //     Navigator.pop(context);
    //   } catch (e) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text('Failed to update info: $e')),
    //     );
    //   }
    // } else {
    //   Navigator.pop(context);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('기본 정보수정'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
          color: Colors.black,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Text(
                      '이름',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '이름을 입력하세요',
                      ),
                    ),
                    SizedBox(height: 26),
                    Text(
                      '이메일 주소',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '',
                      // _celper.email,
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 26),
                    // Additional widgets for password change and favorites
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: _updateComplete,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  // primary: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  '수정완료',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
