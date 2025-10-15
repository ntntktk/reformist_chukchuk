import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/service/search_service.dart';
import 'package:lms_app/_chukchuk/util/app_utils.dart';

class CompanySearchField extends StatefulWidget {
  final Function(String) onChanged;
  final String? initialValue;
  final bool isLoading;

  const CompanySearchField({
    super.key,
    required this.onChanged,
    this.initialValue,
    this.isLoading = false,
  });

  @override
  State<CompanySearchField> createState() => _CompanySearchFieldState();
}

class _CompanySearchFieldState extends State<CompanySearchField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged(String value) {
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('회사', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          decoration: AppUtils.inputDecoration(
            hintText: "회사 이름을 검색해주세요",
            suffixIcon: widget.isLoading
                ? const Padding(
                    padding: EdgeInsets.all(8),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : const Icon(Icons.search),
          ),
          onChanged: _onTextChanged,
        ),
      ],
    );
  }
}

// class CompanySearchField extends StatefulWidget {
//   final Function(String) onChanged;
//   final Function(String) onCompanySelected;
//   final String? initialValue;

//   const CompanySearchField({
//     super.key,
//     required this.onChanged,
//     required this.onCompanySelected,
//     this.initialValue,
//   });

//   @override
//   State<CompanySearchField> createState() => _CompanySearchFieldState();
// }

// class _CompanySearchFieldState extends State<CompanySearchField> {
//   late TextEditingController _controller;
//   List<CompanyInfo> companyList = [];
//   String query = '';
//   bool isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(text: widget.initialValue ?? '');
//     query = widget.initialValue ?? '';
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _searchCompany(String value) async {
//     setState(() {
//       query = value;
//       isLoading = true;
//     });

//     widget.onChanged(value);

//     if (value.isEmpty) {
//       setState(() {
//         companyList = [];
//         isLoading = false;
//       });
//       return;
//     }

//     try {
//       final result = await CompanySearchService.searchCompanyByName(value);
//       setState(() {
//         companyList = result;
//       });
//     } catch (e) {
//       setState(() {
//         companyList = [];
//       });
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   void _selectCompany(CompanyInfo company) {
//     setState(() {
//       _controller.text = company.name;
//       companyList = [];
//     });
//     widget.onCompanySelected(company.name);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('회사', style: TextStyle(fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _controller,
//           decoration: AppUtils.inputDecoration(
//             hintText: "회사 이름을 검색해주세요",
//             suffixIcon: isLoading
//                 ? const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: CircularProgressIndicator(strokeWidth: 2),
//                   )
//                 : const Icon(Icons.search),
//           ),
//           onChanged: _searchCompany,
//         ),
//         if (companyList.isNotEmpty)
//           ...List.generate(
//             companyList.length,
//             (index) {
//               final company = companyList[index];
//               return Column(
//                 children: [
//                   const SizedBox(height: 8),
//                   ListTile(
//                     title: Text(company.name),
//                     subtitle: Text(
//                       company.address,
//                       style: const TextStyle(color: Colors.grey),
//                     ),
//                     onTap: () => _selectCompany(company),
//                   ),
//                 ],
//               );
//             },
//           )
//       ],
//     );
//   }
// }

class CompanyInfo {
  final String name;
  final String address;
  final String registrationNumber;

  CompanyInfo({
    required this.name,
    required this.address,
    required this.registrationNumber,
  });

  factory CompanyInfo.fromJson(Map json) {
    // factory CompanyInfo.fromJson(Map<String, dynamic> json) {
    return CompanyInfo(
      name: json['wkplNm'] ?? '',
      address: json['wkplRoadNmDtlAddr'] ?? '',
      registrationNumber: json['bzowrRgstNo'] ?? '',
    );
  }
}


// class _CompanySearchFieldState extends State<CompanySearchField> {
//   late TextEditingController _controller;
//   String query = '';
//   List<String> companyList = [];

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController(text: widget.initialValue ?? '');
//     query = widget.initialValue ?? '';
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _searchCompany(String value) {
//     setState(() {
//       query = value;
//       companyList = value.isNotEmpty
//           ? List.generate(5, (index) => '$value(주)') // 실제 API 연동 가능
//           : [];
//     });
//     widget.onChanged(value);
//   }

//   void _selectCompany(String name) {
//     setState(() {
//       _controller.text = name;
//       query = name;
//       companyList = [];
//     });
//     widget.onCompanySelected(name);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('회사',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _controller,
//           decoration: AppUtils.inputDecoration(
//             hintText: "회사 이름을 검색해주세요",
//             suffixIcon: const Icon(Icons.search),
//           ),
//           onChanged: _searchCompany,
//         ),
//         // if (companyList.isNotEmpty) ...[
//         //   const SizedBox(height: 16),
//         //   SizedBox(
//         //     height: 240,
//         //     child: ListView.separated(
//         //       itemCount: companyList.length,
//         //       separatorBuilder: (_, __) =>
//         //           const Divider(height: 1, color: Color(0xFFE0E0E0)),
//         //       itemBuilder: (context, index) {
//         //         final name = companyList[index];
//         //         return ListTile(
//         //           title: Text(name),
//         //           subtitle: const Text("제약 · 바이오",
//         //               style: TextStyle(color: Colors.grey)),
//         //           onTap: () => _selectCompany(name),
//         //         );
//         //       },
//         //     ),
//         //   ),
//         // ],
//       ],
//     );
//   }
// }



// class CompanySearchField extends StatefulWidget {
//   final Function(String) onChanged;
//   final Function(String) onCompanySelected;

//   const CompanySearchField({
//     super.key,
//     required this.onChanged,
//     required this.onCompanySelected,
//   });

//   @override
//   State<CompanySearchField> createState() => _CompanySearchFieldState();
// }

// class _CompanySearchFieldState extends State<CompanySearchField> {
//   final ScrollController _scrollController = ScrollController();
//   String query = '';
//   List<String> companyList = [];

//   void _searchCompany(String value) {
//     setState(() {
//       query = value;
//       // TODO: 실제 검색 API 연동
//       companyList = value.isNotEmpty
//           ? List.generate(5, (index) => '$value(주)') // mock data
//           : [];
//     });
//     widget.onChanged(value);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 🔷 Sticky Header
//         Container(
//           color: Colors.white,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text('회사',
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//               const SizedBox(height: 8),
//               TextField(
//                 decoration: AppUtils.inputDecoration(
//                   hintText: "회사 이름을 검색해주세요",
//                   suffixIcon: const Icon(Icons.search),
//                 ),
//                 onChanged: _searchCompany,
//               ),
//             ],
//           ),
//         ),

//         // 🔷 검색 결과 리스트
//         if (companyList.isNotEmpty) ...[
//           const SizedBox(height: 16),
//           SizedBox(
//             height: 240, // 적당한 높이
//             child: ListView.separated(
//               controller: _scrollController,
//               itemCount: companyList.length,
//               separatorBuilder: (_, __) =>
//                   const Divider(height: 1, color: Color(0xFFE0E0E0)),
//               itemBuilder: (context, index) {
//                 final name = companyList[index];
//                 return ListTile(
//                   title: Text(name),
//                   subtitle: const Text("제약 · 바이오",
//                       style: TextStyle(color: Colors.grey)),
//                   onTap: () {
//                     widget.onCompanySelected(name);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ],
//     );
//   }
// }

// class CompanySearchField extends StatefulWidget {
//   final Function(String) onChanged;

//   const CompanySearchField({super.key, required this.onChanged});

//   @override
//   State<CompanySearchField> createState() => _CompanySearchFieldState();
// }

// class _CompanySearchFieldState extends State<CompanySearchField> {
//   final TextEditingController _controller = TextEditingController();

//   Future<void> _openCompanySearch() async {
//     final keyword = _controller.text.trim();
//     if (keyword.isEmpty) return;

//     try {
//       final resultList =
//           await CompanySearchService.searchCompanyByName(keyword);

//       if (resultList.isEmpty) {
//         showDialog(
//           context: context,
//           builder: (_) => AlertDialog(
//             title: const Text("검색 결과 없음"),
//             content: const Text("일치하는 회사가 없습니다."),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("확인"),
//               ),
//             ],
//           ),
//         );
//         return;
//       }

//       // 결과 모달 띄우기
//       final selected = await showModalBottomSheet<String>(
//         context: context,
//         builder: (_) {
//           return ListView.separated(
//             itemCount: resultList.length,
//             itemBuilder: (_, index) {
//               final item = resultList[index];
//               return ListTile(
//                 title: Text(item['wkplNm'] ?? '-'),
//                 subtitle: Text(item['wkplRoadNmDtlAddr'] ?? ''),
//                 onTap: () => Navigator.pop(context, item['wkplNm']),
//               );
//             },
//             separatorBuilder: (_, __) => const Divider(height: 1),
//           );
//         },
//       );

//       if (selected != null) {
//         _controller.text = selected;
//         widget.onChanged(selected);
//       }
//     } catch (e) {
//       debugPrint("회사 검색 오류: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("회사 검색 중 오류가 발생했습니다.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('회사',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _controller,
//           decoration: AppUtils.inputDecoration(
//             hintText: "회사 이름을 검색해주세요",
//             suffixIcon: IconButton(
//               icon: const Icon(Icons.search),
//               onPressed: _openCompanySearch,
//             ),
//           ),
//           onChanged: widget.onChanged,
//         ),
//       ],
//     );
//   }
// }

// class CompanySearchField extends StatelessWidget {
//   final Function(String) onChanged;

//   const CompanySearchField({super.key, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('회사',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//         const SizedBox(height: 8),
//         TextField(
//           decoration: AppUtils.inputDecoration(
//             hintText: "회사 이름을 검색해주세요",
//             suffixIcon: const Icon(Icons.search),
//           ),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }

// class CompanySearchField extends StatelessWidget {
//   final Function(String) onChanged;

//   const CompanySearchField({super.key, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       decoration: InputDecoration(
//         labelText: "회사",
//         hintText: "회사 이름을 검색해주세요",
//         filled: true,
//         fillColor: const Color(0xFFF1F3F5), // 연한 회색 배경
//         border: const OutlineInputBorder(),
//         suffixIcon: IconButton(
//           icon: const Icon(Icons.search),
//           onPressed: () {
//             // TODO: 회사 검색 팝업 또는 리스트 열기
//           },
//         ),
//       ),
//       onChanged: onChanged,
//     );
//   }
// }
