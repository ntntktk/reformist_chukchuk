import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:file_picker/file_picker.dart';
import 'package:lms_app/_chukchuk/util/constant.dart';
import 'package:logger/logger.dart';
import 'package:read_pdf_text/read_pdf_text.dart';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';

class MentorCareerForm extends StatefulWidget {
  final Function(List<Map<String, dynamic>>) onChanged;
  final Function(List<Map<String, dynamic>>) onSubmit; // ✅ 콜백 추가

  const MentorCareerForm(
      {super.key, required this.onChanged, required this.onSubmit});

  @override
  _MentorCareerFormState createState() => _MentorCareerFormState();
}

class _MentorCareerFormState extends State<MentorCareerForm> {
  List<Map<String, dynamic>> careers = [];
  final openAI = OpenAI.instance.build(
    token: Constants.chatgptToken,
    baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 10)),
  );

  void _updateCareer(int index, String key, dynamic value) {
    setState(() {
      careers[index][key] = value;
      widget.onChanged(careers);
    });
  }

  void _deleteCareer(int index) {
    setState(() {
      careers.removeAt(index);
      widget.onChanged(careers);
    });
  }

  /// **📂 PDF 이력서 업로드 및 자동 입력**
  Future<void> _uploadResume() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      String filePath = result.files.single.path!;
      await _parseResume(filePath);
    }
  }

  /// **📝 PDF 내용 파싱 및 GPT를 통한 경력 정보 추출**
  Future<void> _parseResume(String filePath) async {
    try {
      String text = await ReadPdfText.getPDFtext(filePath);
      print("📌 PDF 텍스트:\n$text");

      await _extractCareersFromGPT(text);
    } catch (e) {
      print("⛔ PDF 파싱 오류: $e");
    }
  }

  /// **🧠 GPT를 활용하여 경력 데이터 JSON 형식으로 변환**
  Future<void> _extractCareersFromGPT(String resumeText) async {
    try {
      final request = ChatCompleteText(
          responseFormat: ResponseFormat.jsonObject,
          messages: [
            {
              "role": "system",
              "content":
                  "You are an AI that extracts work experience details from resumes."
            },
            {
              "role": "user",
              "content": '''
          아래는 사용자의 이력서 텍스트입니다. 이력서에서 경력 정보를 JSON 리스트로 추출하세요. 
          각 항목은 "company" (회사명), "position" (직책), "years" (근무연수) 키를 포함해야 합니다.
          이외의 정보는 포함하지 마세요.
          ```$resumeText```
          JSON 형식:
          [
            {"company": "String", "position": "String", "years": "String"}
          ]
          '''
            }
          ],
          maxToken: 2000,
          model: Gpt4oMiniChatModel());

      final response = await openAI.onChatCompletion(request: request);

      if (response != null) {
        String gptOutput = response.choices.last.message?.content ?? "[]";
        Logger().i("✅ GPT 출력:\n$gptOutput");

        List<Map<String, dynamic>> extractedCareers =
            List<Map<String, dynamic>>.from(
                List<dynamic>.from(await parseJson(gptOutput)));

        setState(() {
          careers = extractedCareers.map((career) {
            return {
              ...career,
              "selected": true // ✅ 기본 체크 상태 추가
            };
          }).toList();
          widget.onChanged(careers);
        });
      } else {
        print("⚠️ GPT 응답이 없습니다.");
      }
    } catch (e) {
      print("⛔ GPT API 오류: $e");
    }
  }

  Future<List<Map<String, dynamic>>> parseJson(String jsonString) async {
    try {
      return List<Map<String, dynamic>>.from(List<dynamic>.from(
          await Future.value(jsonString.contains("[")
              ? json.decode(jsonString)['work_experience']
              : [])));
    } catch (e) {
      print("⛔ JSON 파싱 오류: $e");
      return [];
    }
  }

  /// ✅ 선택된 경력을 MentorBasicInfoForm으로 전달
  void _submitSelectedCareers() {
    List<Map<String, dynamic>> selectedCareers =
        careers.where((career) => career['selected'] == true).toList();

    widget.onSubmit(selectedCareers);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("경력 사항",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _uploadResume,
          icon: const Icon(Icons.upload_file),
          label: const Text("이력서 업로드"),
        ),
        const SizedBox(height: 10),
        ...careers.asMap().entries.map((entry) {
          int index = entry.key;
          Map<String, dynamic> career = entry.value;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: ListTile(
              leading: Checkbox(
                value: career['selected'],
                onChanged: (bool? value) {
                  _updateCareer(index, 'selected', value ?? false);
                },
              ),
              title: Text("회사: ${career['company']}"),
              subtitle:
                  Text("직책: ${career['position']} / 연차: ${career['years']}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteCareer(index),
              ),
            ),
          );
        }).toList(),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _submitSelectedCareers,
          icon: const Icon(Icons.send),
          label: const Text("선택한 경력 제출"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
