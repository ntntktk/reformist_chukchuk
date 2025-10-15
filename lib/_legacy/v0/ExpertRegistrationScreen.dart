// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert/expert_controller.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/api/expert_controller.dart';

// class ExpertRegistrationScreen extends ConsumerStatefulWidget {
//   final String userId;

//   const ExpertRegistrationScreen({super.key, required this.userId});

//   @override
//   ConsumerState<ExpertRegistrationScreen> createState() =>
//       _ExpertRegistrationScreenState();
// }

// class _ExpertRegistrationScreenState
//     extends ConsumerState<ExpertRegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   String company = "";
//   String jobTitle = "";
//   int experience = 0;
//   String? education;
//   List<String>? awards;
//   List<String>? activities;
//   List<String>? benefits;

//   @override
//   Widget build(BuildContext context) {
//     final expertState = ref.watch(expertControllerProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("전문가 등록")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 decoration: const InputDecoration(labelText: "직장"),
//                 onChanged: (value) => company = value,
//                 validator: (value) => value!.isEmpty ? "필수 입력 사항입니다" : null,
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: "직무"),
//                 onChanged: (value) => jobTitle = value,
//                 validator: (value) => value!.isEmpty ? "필수 입력 사항입니다" : null,
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: "경력 (년)"),
//                 keyboardType: TextInputType.number,
//                 onChanged: (value) => experience = int.tryParse(value) ?? 0,
//                 validator: (value) => value!.isEmpty ? "필수 입력 사항입니다" : null,
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: "출신 학교 (선택)"),
//                 onChanged: (value) => education = value,
//               ),
//               ElevatedButton(
//                 onPressed: () async {
//                   if (_formKey.currentState!.validate()) {
//                     await ref
//                         .read(expertControllerProvider.notifier)
//                         .registerExpert(
//                           userId: widget.userId,
//                           company: company,
//                           jobTitle: jobTitle,
//                           experience: experience,
//                           education: education,
//                           awards: awards,
//                           activities: activities,
//                           benefits: benefits,
//                         );

//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text("✅ 전문가 등록 완료!")),
//                     );

//                     Navigator.pop(context);
//                   }
//                 },
//                 child: const Text("등록하기"),
//               ),
//               if (expertState is AsyncError) ...[
//                 Text("❌ 오류: ${expertState.error}"),
//               ]
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
