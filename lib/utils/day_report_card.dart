import 'package:flutter/material.dart';

class DayReportCard extends StatelessWidget {
  final String date;
  final String amount;
  final Function()? onTap;
  const DayReportCard(
      {super.key,
      required this.date,
      required this.amount,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(Icons.calendar_today_rounded,color: Color(0xFF565C95),),
      title: Text(date,style: TextStyle(fontSize:14),),
      trailing: Text(amount,style: TextStyle(fontSize: 14),),
    );
  }
}
