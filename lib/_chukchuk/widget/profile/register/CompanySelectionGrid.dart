import 'package:flutter/material.dart';

class CompanySelectionGrid extends StatefulWidget {
  final List<String> selectedCompanies;
  final ValueChanged<List<String>> onSelectionChanged;

  const CompanySelectionGrid({
    super.key,
    required this.selectedCompanies,
    required this.onSelectionChanged,
  });

  @override
  _CompanySelectionGridState createState() => _CompanySelectionGridState();
}

class _CompanySelectionGridState extends State<CompanySelectionGrid> {
  final List<String> companies = [
    "대기업",
    "중소/중견 기업",
    "국내 위치 외국계 기업",
    "해외 위치 다국적 기업"
  ];

  void _toggleSelection(String company) {
    setState(() {
      if (widget.selectedCompanies.contains(company)) {
        widget.selectedCompanies.remove(company);
      } else if (widget.selectedCompanies.length < 3) {
        widget.selectedCompanies.add(company);
      }
    });
    widget.onSelectionChanged(widget.selectedCompanies);
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 2.2,
      children: companies.map((company) {
        final isSelected = widget.selectedCompanies.contains(company);
        return GestureDetector(
          onTap: () => _toggleSelection(company),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blueAccent : Colors.grey[800],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                company,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey[400],
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
