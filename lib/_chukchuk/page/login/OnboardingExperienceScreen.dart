import 'package:flutter/material.dart';

class OnboardingExperienceScreen extends StatefulWidget {
  final VoidCallback onNext;

  const OnboardingExperienceScreen({super.key, required this.onNext});

  @override
  State<OnboardingExperienceScreen> createState() =>
      _OnboardingExperienceScreenState();
}

class _OnboardingExperienceScreenState
    extends State<OnboardingExperienceScreen> {
  String? selectedOption; // '없어요' or '있어요'
  String? selectedExperience;

  final List<String> experiences = [
    '1년 미만',
    '1~3년',
    '3~5년',
    '5년 이상',
  ];

  bool get isValid => selectedOption != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),
            const Text(
              '관련 경력이 있으신가요?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('복수선택 가능', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            _buildOption('아직 없어요'),
            _buildOption('있어요'),
            if (selectedOption == '있어요') ...[
              const SizedBox(height: 24),
              _buildExperienceSelector(),
            ],
            const Spacer(),
            _buildContinueButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(String label) {
    final isSelected = selectedOption == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOption = label;
          if (label == '없어요') selectedExperience = null;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xF0F5F9FF) : const Color(0xFFF9FBFD),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF1D4EF0) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(
                    color:
                        isSelected ? const Color(0xFF1D4EF0) : Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: 16)),
            Icon(
              Icons.check_circle,
              color:
                  isSelected ? const Color(0xFF1D4EF0) : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceSelector() {
    return TextField(
      readOnly: true,
      onTap: () async {
        final selected = await showModalBottomSheet<String>(
          context: context,
          builder: (_) {
            return ListView(
              children: experiences
                  .map((exp) => ListTile(
                        title: Text(exp),
                        onTap: () => Navigator.pop(context, exp),
                      ))
                  .toList(),
            );
          },
        );

        if (selected != null) {
          setState(() {
            selectedExperience = selected;
          });
        }
      },
      decoration: InputDecoration(
        hintText: selectedExperience ?? '경력을 선택해주세요',
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: const Color(0xFFF9FBFD),
        suffixIcon: const Icon(Icons.keyboard_arrow_down),
      ),
    );
  }

  Widget _buildContinueButton() {
    final canContinue = selectedOption != null &&
        (selectedOption == '없어요' || selectedExperience != null);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: ElevatedButton(
        onPressed: canContinue ? widget.onNext : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              canContinue ? const Color(0xFF1D4EF0) : const Color(0xFFEAEDEF),
          foregroundColor: canContinue ? Colors.white : const Color(0xFFB0B4BA),
          minimumSize: const Size.fromHeight(56),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text("계속하기", style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
