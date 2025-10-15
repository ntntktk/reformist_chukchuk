import 'package:flutter/material.dart';

class EducationFormBody extends StatelessWidget {
  const EducationFormBody({super.key});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey[300]!),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("* 필수 입력 항목입니다",
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 28),

          /// 학교명
          const Text("학교명*", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: "척척대학교",
              counterText: "0 / 50자",
              border: border,
              enabledBorder: border,
              focusedBorder:
                  border.copyWith(borderSide: BorderSide(color: Colors.black)),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
            maxLength: 50,
          ),
          const SizedBox(height: 28),

          /// 전공명
          const Text("전공명", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: "척척대학교",
              counterText: "0 / 50자",
              border: border,
              enabledBorder: border,
              focusedBorder:
                  border.copyWith(borderSide: BorderSide(color: Colors.black)),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
            maxLength: 50,
          ),
          const SizedBox(height: 28),

          /// 학위
          const Text("학위", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            items: const [
              DropdownMenuItem(value: "학사", child: Text("학사")),
              DropdownMenuItem(value: "석사", child: Text("석사")),
              DropdownMenuItem(value: "박사", child: Text("박사")),
            ],
            onChanged: (_) {},
            decoration: InputDecoration(
              hintText: "학사",
              border: border,
              enabledBorder: border,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
          ),
          const SizedBox(height: 36),

          /// 증빙자료
          const Text("증빙 자료 첨부", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              // TODO: 첨부 로직
            },
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Center(
                child: Icon(Icons.add, size: 28, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.info_outline, size: 16, color: Colors.grey), // 설명 아이콘
              SizedBox(width: 4),
              Expanded(
                child: Text(
                  "증빙 자료는 학력을 확인하는 용도로 사용되며 멘티에게 노출되지 않습니다",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
