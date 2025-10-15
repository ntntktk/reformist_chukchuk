import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/ui/model/celper.dart';
import 'package:provider/provider.dart';
// import 'package:your_app/services/celper_service.dart';
// import 'package:your_app/models/celper.dart';

class ModifyProfileFile extends StatefulWidget {
  // TODO: CP 셀퍼 모델 추가
  final Celper userInfo;

  ModifyProfileFile({
    required this.userInfo,
  });

  @override
  _ModifyProfileFileState createState() => _ModifyProfileFileState();
}

class _ModifyProfileFileState extends State<ModifyProfileFile> {
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  int _selectedDefaultImage = -1;
  bool _isProcessing = false;

  final List<String> _defaultImageUrls = [
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-mymmy.png',
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-cowboy.png',
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-halequin.png',
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-cat.png',
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-wizard.png',
    'https://celping-s3.s3.ap-northeast-2.amazonaws.com/public/defaultImg/character-redhood.png',
  ];

  Future<void> _pickImageFromGallery() async {
    final pickedFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 100);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _selectedDefaultImage = -1;
      });
    }
  }

  void _selectDefaultImage(int index) {
    setState(() {
      _selectedImage = null;
      _selectedDefaultImage = index;
    });
  }

  Future<void> _uploadProfileImage() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      // final celperService = Provider.of<CelperService>(context, listen: false);
      if (_selectedImage != null) {
        // File to Map
        _selectedImage = await compressImage(_selectedImage!);
        await AuthService(apiClient: apiClient).postCelperFiles(
            // celperService.uploadProfileImage(
            widget.userInfo.idx,
            // widget.userInfo.id,
            {
              'file': _selectedImage!.path,
            });
      } else if (_selectedDefaultImage >= 0) {
        await setDefaultProfileImage(
            // celperService.setDefaultProfileImage(
            widget.userInfo.idx,
            _defaultImageUrls[_selectedDefaultImage]);
      }
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('프로필 설정'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImageFromGallery,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _selectedImage != null
                            ? FileImage(_selectedImage!)
                            : (_selectedDefaultImage >= 0
                                ? NetworkImage(_defaultImageUrls[
                                    _selectedDefaultImage]) as ImageProvider
                                : AssetImage('assets/common/placeholder.png')),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextButton(
                      onPressed: _pickImageFromGallery,
                      child: Text('프로필 사진 변경',
                          style: TextStyle(color: Colors.blue)),
                    ),
                    Divider(),
                    SizedBox(height: 10),
                    Text('기본 프로필 선택',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            List.generate(_defaultImageUrls.length, (index) {
                          return GestureDetector(
                            onTap: () => _selectDefaultImage(index),
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _selectedDefaultImage == index
                                      ? Colors.blue
                                      : Colors.grey,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: CircleAvatar(
                                radius: 34,
                                backgroundImage:
                                    NetworkImage(_defaultImageUrls[index]),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed:
                    (_selectedImage != null || _selectedDefaultImage >= 0) &&
                            !_isProcessing
                        ? _uploadProfileImage
                        : null,
                child: _isProcessing
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('프로필 사진 변경'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  backgroundColor: Colors.blue,
                  // primary: Colors.blue,
                  // onSurface: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  compressImage(File file) async {
    final filePath = file.absolute.path;
    final lastIndex = filePath.lastIndexOf(new RegExp(r'.jp'));
    final splitted = filePath.substring(0, (lastIndex));
    final outPath = "${splitted}_compressed.jpg";
    final compressedImage = await FlutterImageCompress.compressAndGetFile(
      filePath,
      outPath,
      quality: 50,
    );

    return compressedImage;
  }

  Future<void> setDefaultProfileImage(int idx, String defaultImageUrl) async {
    try {
      // Example API call using a placeholder API client
      final response =
          await AuthService(apiClient: apiClient).postCelperFiles(idx, {
        'file': defaultImageUrl,
      });

      if (response?.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('기본 프로필 이미지가 설정되었습니다.')),
        );
      } else {
        throw Exception('Failed to set default profile image.');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error setting profile image: $e')),
      );
    }
  }

  // setDefaultProfileImage(int idx, String defaultImageUrl) {

  // }
}
