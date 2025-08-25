import 'package:flutter/material.dart';

class SalesManager extends StatefulWidget {
  const SalesManager({super.key});

  @override
  State<SalesManager> createState() => _SalesManagerState();
}

class _SalesManagerState extends State<SalesManager> {
  final List<String> filters = [
    "Today", "Yesterday", "Last Week", "This Week", "Last Month", "This Month"
  ];
  int selectedFilterIndex = 0;

  // Updated example table data with one fewer row at the bottom and one new column added
  final List<List<String>> tableData = [
    ["Nursing\nEMP112", "₹ 8,596", "₹ 11,4", "₹ 8,596", "₹ 8,596", "₹ 8,596", "₹ 8,596", "₹ 8,596", "₹ 8,596"], // extra column added here
    ["Ravi Kumar\nHMEMP021", "₹ 6,341", "₹ 4,2", "₹ 6,341", "₹ 6,341", "₹ 6,341", "₹ 6,341", "₹ 6,341", "₹ 6,341"],
    ["Venkat 1\nEMP47", "₹ 6,228", "₹ 12,8", "₹ 6,228", "₹ 6,228", "₹ 6,228", "₹ 6,228", "₹ 6,228", "₹ 6,228"],
    // Removed the last row ["-", "-", "-", "-", "-", "-", "-", "-"]
  ];

  // Added one new column to the columns list
  final List<String> columns = [
    "Name", "Business", "Deposits", "OutStanding", "Active", "Locked", "Total", "Mail", "New Column"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text(
          'Sales Manager',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          icon: Image.asset(
            "assets/max.png",
            width: 34,
            height: 34,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom TabBar
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(filters.length, (i) {
                  final selected = selectedFilterIndex == i;
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.0),
                    child: GestureDetector(
                      onTap: () => setState(() => selectedFilterIndex = i),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? Colors.white : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Color(0xFF565C95),
                            width: 2,
                          ),
                        ),
                        child: Text(
                          filters[i],
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF565C95),
                            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Text(
                  "07-Aug-2025",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
                ),
                Spacer(),
                Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                        color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: Icon(Icons.percent_outlined, color: Color(0xFF6966A0))),
                SizedBox(width: 16),
                Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                        color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: Icon(Icons.grid_on, color: Color(0xFF6966A0))),
              ],
            ),
            SizedBox(height: 14),
            TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
              ),
            ),
            SizedBox(height: 18),
            // Table with scroll and borders
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  child: Table(
                    border: TableBorder.all(
                      color: Color(0xFFCAC4E2), // light gray from image
                      width: 1.1,
                    ),
                    // Adjusted columnWidths for the new column count
                    columnWidths: {
                      for (int i = 0; i < columns.length; i++) i: FixedColumnWidth(120),
                    },
                    children: [
                      TableRow(
                        children: columns.map((col) {
                          return Container(
                            color: Color(0xFF6966A0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12.0, horizontal: 6.0),
                                  child: FittedBox(
                                    child: Text(
                                      col,
                                      style: TextStyle(
                                          color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 1),
                                Icon(Icons.tune, color: Colors.white, size: 16),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      ...tableData.map((row) {
                        return TableRow(
                          children: row.map((cell) {
                            return Container(
                              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 6.0),
                              child: Text(
                                cell,
                                style: TextStyle(
                                  color: cell.contains('₹') ? Colors.green : Colors.black87,
                                  fontWeight: cell.contains('₹')
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
