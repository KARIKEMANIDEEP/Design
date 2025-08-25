import 'package:flutter/material.dart';

class TimeReportCard extends StatelessWidget {
  final String date;
  final String amount;
  // final Function()? onTap;
  const TimeReportCard({
    super.key,
    required this.date,
    required this.amount,
    // required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // onTap: onTap,
      leading: Icon(Icons.access_time),
      title: Text(date,style: TextStyle(fontSize: 14),),
      trailing: FittedBox(child: Text(amount,style: TextStyle(fontSize: 14),)),
    );
  }
}
