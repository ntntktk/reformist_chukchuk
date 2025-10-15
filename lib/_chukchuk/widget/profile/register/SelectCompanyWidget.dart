import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/CompanySelectionGrid.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/PrimaryButton.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/ProgressStepper.dart';
import 'package:lms_app/_chukchuk/widget/profile/register/QuestionText.dart';

class SelectCompanyScreen extends StatefulWidget {
  const SelectCompanyScreen({super.key});

  @override
  _SelectCompanyScreenState createState() => _SelectCompanyScreenState();
}

class _SelectCompanyScreenState extends State<SelectCompanyScreen> {
  List<String> selectedCompanies = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const ProgressStepper(currentStep: 1, totalSteps: 3),
            const QuestionText("현재 관심 있는 곳은 어디인가요?"),
            const Text("최대 3개까지 선택 가능합니다.",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            CompanySelectionGrid(
              selectedCompanies: selectedCompanies,
              onSelectionChanged: (selected) {
                setState(() {
                  selectedCompanies = selected;
                });
              },
            ),
            const Spacer(),
            PrimaryButton(
              text: "다음",
              onPressed: selectedCompanies.isNotEmpty
                  ? () {
                      // 다음 화면 이동
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
