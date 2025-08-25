import 'package:design/utils/time_report_card.dart';
import 'package:flutter/material.dart';

class DailyReportBottomSheet extends StatefulWidget {
  final String date;
  final String designation;
  final String name;
  final String totalAmount;
  const DailyReportBottomSheet({
    super.key,
    required this.name,
    required this.designation,
    required this.date,
    required this.totalAmount,
  });

  @override
  State<DailyReportBottomSheet> createState() => _DailyReportBottomSheetState();
}

class _DailyReportBottomSheetState extends State<DailyReportBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0), // 👈 gives space inside card
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // keeps left group & right text apart
                children: [
                  Row( // 👈 group icon + name together
                    children: [
                      Icon(Icons.person_pin_outlined, color: Color(0xFF565C95)),
                      SizedBox(width: 6), // small gap between icon & name
                      Text(
                        widget.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  FittedBox(
                    child: Text(
                      widget.designation,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              )

            ),
          ),
          SizedBox(height: 12,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.date),
              FittedBox(child: Text(widget.totalAmount)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return TimeReportCard(
                  date: "12:00 AM",
                  amount: "12,234",
                  // onTap: widget.onTap,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
