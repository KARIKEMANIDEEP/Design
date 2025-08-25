import 'dart:async';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../text_styles.dart';
import 'utils/daily_report_bottom_sheet.dart';
import 'utils/day_report_card.dart';


class DetailsPage extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final int tabIndex;
  const DetailsPage({Key? key, required this.items, required this.tabIndex})
      : super(key: key);

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  bool _isChecked = false;
  List<AnimationController> _controllers = [];
  List<Animation<Offset>> _slideAnimations = [];
  Timer? _animationTimer;

  @override
  void initState() {
    _initializeAnimations();
    _startPeriodicAnimation();

    // Future.delayed(Duration(milliseconds: 600), () {
    //   _showTabs = true;
    //   setState(() {});
    // });
    super.initState();
  }

  bool _showTabs = false;

  void _initializeAnimations() {
    // Update selected tab index immediately
    setState(() {
      _selectedTabIndex = widget.tabIndex;
    });

    // Defer scroll until after first frame (safe)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_selectedTabIndex != null) {
        _scrollToIndex(_selectedTabIndex!);
      }
    });

    // Setup controllers
    _controllers = List.generate(
      widget.items.length,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 900),
        vsync: this,
      ),
    );

    _slideAnimations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0, -0.3), // Move upward more dramatically
      ).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.fastEaseInToSlowEaseOut,
        ),
      );
    }).toList();
  }

  // void _initializeAnimations() {
  //   setState(() {
  //     _selectedTabIndex = widget.tabIndex;
  //     // Defer scroll until after the first frame
  //     WidgetsBinding.instance.addPostFrameCallback((_) {
  //       _scrollToIndex(_selectedTabIndex!);
  //     });
  //   });
  //   _controllers = List.generate(
  //     widget.items.length,
  //     (index) => AnimationController(
  //       duration: const Duration(milliseconds: 600),
  //       vsync: this,
  //     ),
  //   );

  //   _slideAnimations = _controllers.map((controller) {
  //     return Tween<Offset>(
  //       begin: Offset.zero,
  //       end: const Offset(0, -0.3), // Move upward more dramatically
  //     ).animate(CurvedAnimation(
  //       parent: controller,
  //       curve: Curves.easeInOut,
  //     ));
  //   }).toList();
  // }

  void _startPeriodicAnimation() {
    _animationTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      _animateItemsSequentially();
    });
  }

  void _animateItemsSequentially() async {
    for (int i = 0; i < _controllers.length; i++) {
      // Start upward animation
      _controllers[i].forward();

      // Wait for animation to complete then return to original position
      await Future.delayed(const Duration(milliseconds: 1000));
      if (!mounted) return;
      _controllers[i].reverse();

      // Small delay before next item
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  void dispose() {
    _animationTimer?.cancel();
    if (_controllers.isNotEmpty) {
      for (var controller in _controllers) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  int selectedToggleIndex = 0;

  int? _selectedTabIndex = 0; // track which item is selected

  Widget _buildTabs(int index) {
    final item = widget.items[index];
    final bool isSelected = _selectedTabIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index; // update selection
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Hero(
          tag: "card_$index",
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: isSelected
                      ? (item['iconColor'] as Color).withOpacity(.5)
                      : Colors.grey.shade200,
                  width: 2,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item['icon'], size: 14, color: item['iconColor']),
                    const SizedBox(width: 6),
                    Text(
                      item['label'],
                      style: const TextStyle(
                        color: Color(0xFF565C95),
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  final ItemScrollController _itemScrollController = ItemScrollController();
  void _scrollToIndex(int index) {
    _itemScrollController.scrollTo(
      index: index,
      duration: const Duration(milliseconds: 10),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text(
          widget.items[_selectedTabIndex ?? 0]['label'], // example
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 👉 this part will NOT animate
            SizedBox(
              height: 50,
              child: ScrollablePositionedList.builder(
                itemScrollController: _itemScrollController,
                scrollDirection: Axis.horizontal,
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  return _buildTabs(index);
                },
              ),
            ),
            // SizedBox(
            //   height: 55,
            //   child: ListView.builder(
            //     scrollDirection: Axis.horizontal,
            //     physics: const BouncingScrollPhysics(),
            //     itemCount: widget.items.length,
            //     itemBuilder: (context, index) {
            //       return _buildTabs(index);
            //     },
            //   ),
            // ),

            /// 👇 Everything below will slide in from bottom
            Expanded(
              child: SlideInUp(
                duration: const Duration(milliseconds: 1000),
                from: 1000,
                child: _selectedTabIndex == 4
                    ? _buildRegistrationForm()
                    : _selectedTabIndex == 5
                    ? _showDialogBox(context) // 👈 Open dialog when index == 5
                    : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildSummaryCard(
                            'Last Month',
                            '-139845',
                            Colors.black,
                            Icons.calendar_today,
                            Colors.orange,
                          ),
                          _buildSummaryCard(
                            'Today',
                            '2211591',
                            Colors.black,
                            Icons.calendar_today_outlined,
                            Colors.green,
                          ),
                          _buildSummaryCard(
                            'This Month',
                            '2211591',
                            Colors.black,
                            Icons.calendar_month_sharp,
                            Colors.blue,
                          ),
                          _buildSummaryCard(
                            'This Month',
                            '2211591',
                            Colors.black,
                            Icons.calendar_month_sharp,
                            Colors.blue,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text(
                          "01-Aug-2025",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                        const SizedBox(width: 5),
                        const Text("To"),
                        const SizedBox(width: 5),
                        const Text(
                          "08-Aug-2025",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                        const Spacer(),

                        // toggle button
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.grey[300],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () =>
                                      setState(() => selectedToggleIndex = 0),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: selectedToggleIndex == 0
                                          ? Color(0xFF565C95)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Icon(
                                      Icons.credit_card,
                                      color: selectedToggleIndex == 0
                                          ? Colors.white
                                          : Color(0xFF565C95),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () =>
                                      setState(() => selectedToggleIndex = 1),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: selectedToggleIndex == 1
                                          ? Color(0xFF565C95)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Icon(
                                      Icons.grid_view,
                                      color: selectedToggleIndex == 1
                                          ? Colors.white
                                          : Color(0xFF565C95),
                                      size: 28,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    /// Reports section
                    Expanded(child: _buildReportsData()),
                  ],
                ),
              ),
            ),



          ],
        ),
      ),
    );
  }

  Widget _buildReportsData() {
    if (selectedToggleIndex == 0) {
      return _buildListView();
    } else {
      // return ();
      return _buildGridView();
    }
  }

  Widget _buildListView() {
    return ListView.builder(itemBuilder: (context, index) {
      return DayReportCard(
        date: "17-Aug-2025",
        amount: "12,23409",
        onTap: _onDayReportTapped,
      );
    });
  }

  Widget _buildSummaryCard(String label, String value, Color valueColor,
      IconData icon, Color iconColor,
      {String? date}) {
    return Card(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FittedBox(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                FittedBox(
                  child: Text(
                    value.replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (Match m) => '${m[1]},'),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: valueColor),
                  ),
                ),
                if (date != null)
                  FittedBox(
                    child: Text(date,
                        style:
                            const TextStyle(fontSize: 6, color: Colors.grey)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onDayReportTapped() {
    final screenHeight = MediaQuery.of(context).size.height;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // <-- Important for custom height
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            height: screenHeight * .85,
            child: DailyReportBottomSheet(
              name: "Shekar V",
              designation: "CEO",
              date: "17-Aug-2025",
              totalAmount: "1,23,233",
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.0,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: 4, // static count
      itemBuilder: (context, index) {
        // ✅ Static date & amount for testing
        String billDate = "08-Aug-2025";
        String billAmount = "2000001";

        final amount = int.tryParse(billAmount) ?? 0;
        final color = amount < 2000000 ? Colors.red : Colors.green;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border(
              left: BorderSide(
                color: color,
                width: 5,
              ),
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              // ✅ Calendar icon occupies left side
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.calendar_month_outlined,
                    color: Colors.grey, size: 22),
              ),
              const SizedBox(width: 8),

              // ✅ Date and amount on right side in column
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    child: Text(billDate,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)),
                  ),
                  FittedBox(
                    child: Text(billAmount,
                        style: TextStyle(
                            fontSize: 14,
                            color: color,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }



  String formatNumber(String value) {
    try {
      double num = double.parse(value);
      return num.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
    } catch (e) {
      return value;
    }
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Row(
                  children: [
                    StatefulBuilder(
                      builder: (context, setState) {
                        return Checkbox(
                          value: _isChecked,
                          onChanged: (val) {
                            setState(() {
                              _isChecked = val ?? false;
                            });
                          },
                        );
                      },
                    ),
                    const SizedBox(width: 0),
                    Expanded(
                      child: TextFormField(
                        style: registrationForm,
                        decoration: _inputDecoration("Enter Code"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text("Name", style: registrationFormHeading),
                TextFormField(
                  style: registrationForm,
                  decoration: _inputDecoration("Enter Name"),
                ),
                const SizedBox(height: 16),
                Text("Owner Name", style: registrationFormHeading),
                TextFormField(
                  style: registrationForm,
                  decoration: _inputDecoration("Enter Owner Name"),
                ),
                const SizedBox(height: 16),
                Text("Mobile Number", style: registrationFormHeading),
                TextFormField(
                  style: registrationForm,
                  keyboardType: TextInputType.phone,
                  decoration: _inputDecoration("Enter Mobile Number"),
                ),
                const SizedBox(height: 16),
                Text("Mail ID", style: registrationFormHeading),
                TextFormField(
                  style: registrationForm,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _inputDecoration("Enter Mail ID"),
                ),
                const SizedBox(height: 16),
                Text("Address", style: registrationFormHeading),
                TextFormField(
                  style: registrationForm,
                  maxLines: 3,
                  decoration: _inputDecoration("Enter your address during leave"),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  style: registrationForm,
                  decoration: _inputDecoration("Search MKTG EMP").copyWith(
                    suffixIcon: const Icon(Icons.search, size: 18),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  style: registrationForm,
                  decoration: _inputDecoration("Search Tariff Name").copyWith(
                    suffixIcon: const Icon(Icons.search, size: 18),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Request Accepted!')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF565C95),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      "Accept Request",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: registrationForm,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade600, width: 1.2),
      ),
    );
  }

  Widget _showDialogBox(BuildContext context) {
    // Controllers to get the input values
    final TextEditingController mobileController = TextEditingController();
    final TextEditingController billController = TextEditingController();

    // Trigger dialog
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Mobile Number
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Mobile No. :",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              SizedBox(height: 5),
              TextField(
                controller: mobileController,
                decoration: InputDecoration(
                  hintText: "Enter here Mobile No.",
                  border: UnderlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),

              SizedBox(height: 15),

              // OR Text
              Text(
                "OR",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 15),

              // Bill Number
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Bill No.:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              SizedBox(height: 5),
              TextField(
                controller: billController,
                decoration: InputDecoration(
                  hintText: "Enter here Bill No.",
                  border: UnderlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 20),

              // OK Button - Now clickable with GestureDetector
              GestureDetector(
                onTap: () {
                  // Get the entered values
                  String mobileNo = mobileController.text.trim();
                  String billNo = billController.text.trim();

                  // Close the current dialog first
                  Navigator.of(ctx).pop();

                  // Show confirmation popup
                  _showConfirmationPopup(context, mobileNo, billNo);
                },
                child: Container(
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      'OK',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });

    // Return empty container while dialog is shown
    return Container();
  }

// New method to show confirmation popup
  void _showConfirmationPopup(BuildContext context, String mobileNo, String billNo) {
    String message = "";

    if (mobileNo.isNotEmpty && billNo.isNotEmpty) {
      message = "Both Mobile No. ($mobileNo) and Bill No. ($billNo) entered!";
    } else if (mobileNo.isNotEmpty) {
      message = "Mobile No.: $mobileNo";
    } else if (billNo.isNotEmpty) {
      message = "Bill No.: $billNo";
    } else {
      message = "No data entered!";
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(
            "Confirmation",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          content: Text(
            message,
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                setState(() {
                  _selectedTabIndex = 0; // Reset to default tab
                });
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}


// class DetailsPage extends StatefulWidget {
//   final List<Map<String, dynamic>> items;
//   const DetailsPage({Key? key, required this.items}) : super(key: key);

//   @override
//   State<DetailsPage> createState() => _DetailsPageState();
// }

// class _DetailsPageState extends State<DetailsPage>
//     with TickerProviderStateMixin {
//   late List<AnimationController> _controllers;
//   late List<Animation<Offset>> _slideAnimations;
//   Timer? _animationTimer;

//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimations();
//     _startPeriodicAnimation();
//   }

//   void _initializeAnimations() {
//     _controllers = List.generate(
//       widget.items.length,
//       (index) => AnimationController(
//         duration: const Duration(milliseconds: 600),
//         vsync: this,
//       ),
//     );

//     _slideAnimations = _controllers.map((controller) {
//       return Tween<Offset>(
//         begin: Offset.zero,
//         end: const Offset(0, -0.3), // Move upward more dramatically
//       ).animate(CurvedAnimation(
//         parent: controller,
//         curve: Curves.easeInOut,
//       ));
//     }).toList();
//   }

//   void _startPeriodicAnimation() {
//     _animationTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
//       _animateItemsSequentially();
//     });
//   }

//   void _animateItemsSequentially() async {
//     for (int i = 0; i < _controllers.length; i++) {
//       // Start upward animation
//       _controllers[i].forward();

//       // Wait for animation to complete then return to original position
//       await Future.delayed(const Duration(milliseconds: 1000));
//       _controllers[i].reverse();

//       // Small delay before next item
//       await Future.delayed(const Duration(milliseconds: 500));
//     }
//   }

//   @override
//   void dispose() {
//     _animationTimer?.cancel();
//     for (var controller in _controllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   Widget _buildGridItem(int index) {
//     final item = widget.items[index];

//     return SlideTransition(
//       position: _slideAnimations[index],
//       child: Hero(
//         tag: "card_$index",
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: 140, // Fixed width for horizontal scrolling
//             margin: const EdgeInsets.only(right: 12),
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: item['color'],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     item['icon'],
//                     size: 24,
//                     color: item['iconColor'],
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   item['label'],
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                   textAlign: TextAlign.center,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       appBar: AppBar(
//         title: const Text(
//           "Details",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: Theme.of(context).primaryColor,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Dashboard Overview",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey.shade800,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Items animate upward individually and scroll horizontally",
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Horizontal scrolling grid items
//             SizedBox(
//               height: 160,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: widget.items.length,
//                 itemBuilder: (context, index) {
//                   return _buildGridItem(index);
//                 },
//               ),
//             ),

//             const SizedBox(height: 30),

//             // Content area with stats
//             Expanded(
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       blurRadius: 20,
//                       offset: const Offset(0, 10),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.analytics_outlined,
//                       size: 48,
//                       color: Theme.of(context).primaryColor.withOpacity(0.7),
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       "Dashboard Analytics",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       "Scroll horizontally to see all items.\nEach item animates upward individually!",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey.shade600,
//                         height: 1.5,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     // Sample data display
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         _buildStatCard("Total Items", "${widget.items.length}"),
//                         _buildStatCard("Active", "8"),
//                         _buildStatCard("Pending", "1"),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 16),

//             // Info card at bottom
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade50,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.blue.shade200),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.swipe_left,
//                     color: Colors.blue.shade600,
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       "Swipe horizontally to see all items • Upward animations every 4 seconds",
//                       style: TextStyle(
//                         color: Colors.blue.shade800,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(String label, String value) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Theme.of(context).primaryColor,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11,
//               color: Colors.grey.shade600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class DetailsPage extends StatefulWidget {
//   final List<Map<String, dynamic>> items;
//   const DetailsPage({Key? key, required this.items}) : super(key: key);

//   @override
//   State<DetailsPage> createState() => _DetailsPageState();
// }

// class _DetailsPageState extends State<DetailsPage>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late List<AnimationController> _shuttleControllers;
//   late List<Animation<Offset>> _shuttleAnimations;
//   Timer? _shuttleTimer;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 400),
//     );

//     // Initialize shuttle animations for horizontal movement
//     _initializeShuttleAnimations();

//     // Start animation right after page builds
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _controller.forward();
//       // Start shuttle animation after initial slide-in completes
//       Future.delayed(const Duration(milliseconds: 500), () {
//         _startShuttleAnimation();
//       });
//     });
//   }

//   void _initializeShuttleAnimations() {
//     _shuttleControllers = List.generate(
//       widget.items.length,
//       (index) => AnimationController(
//         duration: const Duration(milliseconds: 800),
//         vsync: this,
//       ),
//     );

//     _shuttleAnimations = _shuttleControllers.map((controller) {
//       return Tween<Offset>(
//         begin: Offset.zero,
//         end: const Offset(0.3, 0), // Move horizontally to the right
//       ).animate(CurvedAnimation(
//         parent: controller,
//         curve: Curves.easeInOut,
//       ));
//     }).toList();
//   }

//   void _startShuttleAnimation() {
//     _shuttleTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
//       _animateShuttleSequentially();
//     });
//   }

//   void _animateShuttleSequentially() async {
//     for (int i = 0; i < _shuttleControllers.length; i++) {
//       // Move right
//       _shuttleControllers[i].forward();

//       // Wait and then move back
//       await Future.delayed(const Duration(milliseconds: 400));
//       _shuttleControllers[i].reverse();

//       // Small delay before next card
//       await Future.delayed(const Duration(milliseconds: 100));
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _shuttleTimer?.cancel();
//     for (var controller in _shuttleControllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   Widget _buildAnimatedItem(int index) {
//     // Initial slide-in animation from bottom
//     final slideInAnimation = Tween<Offset>(
//       begin: const Offset(0, 1),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeInOut,
//     ));

//     return SlideTransition(
//       position: slideInAnimation,
//       child: SlideTransition(
//         position: _shuttleAnimations[index], // Horizontal shuttle animation
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8),
//           child: Hero(
//             tag: "card_$index",
//             child: Material(
//               color: Colors.transparent,
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.shade100,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.blue.withOpacity(0.2),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Icon from the original card
//                     Container(
//                       padding: const EdgeInsets.all(6),
//                       decoration: BoxDecoration(
//                         color:
//                             widget.items[index]['iconColor'].withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Icon(
//                         widget.items[index]['icon'],
//                         size: 16,
//                         color: widget.items[index]['iconColor'],
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     // Label text
//                     Text(
//                       widget.items[index]['label'],
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       appBar: AppBar(
//         title: const Text(
//           "Details",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: Theme.of(context).primaryColor,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Animated horizontal shuttle section
//           Container(
//             height: 100,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Theme.of(context).primaryColor.withOpacity(0.1),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//             child: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               physics: const BouncingScrollPhysics(),
//               child: Row(
//                 children: List.generate(
//                   widget.items.length,
//                   (index) => _buildAnimatedItem(index),
//                 ),
//               ),
//             ),
//           ),

//           // Divider with some styling
//           Container(
//             height: 1,
//             margin: const EdgeInsets.symmetric(horizontal: 20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.transparent,
//                   Colors.grey.shade300,
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),

//           // Content area
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   // Animated content card
//                   AnimatedContainer(
//                     duration: const Duration(milliseconds: 600),
//                     curve: Curves.easeOutBack,
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           blurRadius: 20,
//                           offset: const Offset(0, 10),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         Icon(
//                           Icons.analytics_outlined,
//                           size: 48,
//                           color:
//                               Theme.of(context).primaryColor.withOpacity(0.7),
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           "Dashboard Analytics",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey.shade800,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           "Watch the cards shuttle horizontally above!\nThis page displays detailed analytics and insights.",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey.shade600,
//                             height: 1.5,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         // Sample data display
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             _buildStatCard(
//                                 "Total Items", "${widget.items.length}"),
//                             _buildStatCard("Active", "8"),
//                             _buildStatCard("Pending", "1"),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // Additional info card
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.blue.shade200),
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons.info_outline,
//                           color: Colors.blue.shade600,
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Text(
//                             "Cards will shuttle horizontally every 2 seconds, moving right and then back to position.",
//                             style: TextStyle(
//                               color: Colors.blue.shade800,
//                               fontSize: 13,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatCard(String label, String value) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Theme.of(context).primaryColor,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11,
//               color: Colors.grey.shade600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class DetailsPage extends StatefulWidget {
//   final List<Map<String, dynamic>> items;
//   const DetailsPage({Key? key, required this.items}) : super(key: key);

//   @override
//   State<DetailsPage> createState() => _DetailsPageState();
// }

// class _DetailsPageState extends State<DetailsPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 400), // all items move together
//     );

//     // Start animation right after page builds
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _controller.forward();
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Widget _buildAnimatedItem(int index) {
//     final animation = Tween<Offset>(
//       begin: const Offset(0, 1), // start from below
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeInOut,
//     ));

//     return SlideTransition(
//       position: animation,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 8),
//         child: Hero(
//           tag: "card_$index",
//           child: Material(
//             color: Colors.transparent,
//             child: Chip(
//               label: Text(widget.items[index]['label']),
//               backgroundColor: Colors.blue.shade100,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Details")),
//       body: Column(
//         children: [
//           SizedBox(
//             height: 80,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: widget.items.length,
//               itemBuilder: (context, index) {
//                 return _buildAnimatedItem(index);
//               },
//             ),
//           ),
//           const Divider(),
//           const Expanded(
//             child: Center(child: Text("Details Content Here")),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:design/screens/home_model.dart';
// import 'package:design/text_styles.dart';
// import 'package:design/utils/daily_report_bottom_sheet.dart';
// import 'package:flutter/material.dart';
// import 'package:animate_do/animate_do.dart';

// import 'utils/day_report_card.dart';

// class CardDetailsPage extends StatefulWidget {
//   final Map<String, dynamic> card;
//   final Offset cardOffset;
//   final Offset catListOffset;
//   final int selectedIndex;
//   final List<Map<String, dynamic>> dashboardCards;
//   final String currentTab;

//   const CardDetailsPage({
//     Key? key,
//     required this.card,
//     required this.cardOffset,
//     required this.catListOffset,
//     required this.selectedIndex,
//     required this.dashboardCards,
//     required this.currentTab,
//   }) : super(key: key);

//   @override
//   _CardDetailsPageState createState() => _CardDetailsPageState();
// }

// class _CardDetailsPageState extends State<CardDetailsPage>
//     with SingleTickerProviderStateMixin {
//   bool _isChecked = false;
//   String currentTab = 'Today(T)';
//   late int _selectedIndex;
//   late List<Map<String, dynamic>> detailData;

//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _franchiseNameController =
//       TextEditingController();
//   final TextEditingController _contactPersonController =
//       TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();

//   late AnimationController _controller;

//   int selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _selectedIndex = widget.selectedIndex;
//     detailData = [
//       {'bILLDT': '08-Aug-2025', 'bILLAMOUNT': '20210', 'sELECTEDFLAG': 'MTD'},
//       {'bILLDT': '07-Aug-2025', 'bILLAMOUNT': '2259995', 'sELECTEDFLAG': 'MTD'},
//       {'bILLDT': '06-Aug-2025', 'bILLAMOUNT': '1558163', 'sELECTEDFLAG': 'MTD'},
//       {'bILLDT': '05-Aug-2025', 'bILLAMOUNT': '1874467', 'sELECTEDFLAG': 'MTD'},
//     ];

//     // animation
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300), // all items move together
//     );
//     // Start animation right after page builds
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _controller.forward();
//     });
//   }

//   @override
//   void dispose() {
//     _franchiseNameController.dispose();
//     _contactPersonController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();

//     // animation
//     _controller.dispose();
//     super.dispose();
//   }

//   Widget _buildAnimatedItem(
//     int index,
//     IconData icon,
//     Color iconColor,
//     String label,
//     bool isSelected,
//   ) {
//     final animation = Tween<Offset>(
//       begin: const Offset(0, 1), // start from below
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeOut,
//     ));

//     Color color = iconColor;

//     return SlideTransition(
//       position: animation,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 8),
//         child: Hero(
//           tag: "card_$index",
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               margin: const EdgeInsets.only(right: 10),
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//               decoration: BoxDecoration(
//                 border: Border.all(
//                     color: isSelected ? color : Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 children: [
//                   Icon(icon, size: 15, color: iconColor),
//                   const SizedBox(width: 6),
//                   Text(
//                     label,
//                     style: TextStyle(
//                       color: Color(0xFF565C95),
//                       fontWeight: FontWeight.w500,
//                       fontSize: 10.5,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget cardsWithoutTag(currentData) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return TweenAnimationBuilder<double>(
//         duration: const Duration(milliseconds: 600),
//         tween: Tween(begin: 1, end: 0),
//         builder: (context, double value, _) {
//           return Hero(
//               tag: 'background_card',
//               child: Material(
//                 child: Container(
//                   color: Colors.white, // Set white background
//                   child: SizedBox(
//                     height: screenHeight * 0.045,
//                     width: screenWidth * 0.9,
//                     child: ListView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: widget.dashboardCards.length,
//                       itemBuilder: (context, index) {
//                         final card = widget.dashboardCards[index];
//                         bool isSelected = index == _selectedIndex;
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 0),
//                           child: InkWell(
//                             onTap: () {
//                               setState(() {
//                                 _selectedIndex = index;
//                               });
//                             },
//                             child: _buildAnimatedItem(
//                               index,
//                               card['icon'],
//                               card['iconColor'],
//                               card['label'],
//                               isSelected,
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ));
//         });
//     // return
//   }

//   String getValueFromData(data, String? key) {
//     if (key == null) return '';
//     switch (key) {
//       case 'bUSINESS':
//         return data.bUSINESS ?? '';
//       case 'dEPOSITS':
//         return data.dEPOSITS ?? '';
//       case 'aVGBUSINESS':
//         return data.aVGBUSINESS ?? '';
//       case 'aVGDEPOSITS':
//         return data.aVGDEPOSITS ?? '';
//       case 'iNVENTORYPURCHASE':
//         return data.iNVENTORYPURCHASE ?? '';
//       case 'iNVENTORYCONSUMPTION':
//         return data.iNVENTORYCONSUMPTION ?? '';
//       case 'tOTAL':
//         return data.tOTAL?.toString() ?? '';
//       default:
//         return '';
//     }
//   }

// String formatNumber(String value) {
//   try {
//     double num = double.parse(value);
//     return num.toStringAsFixed(0).replaceAllMapped(
//         RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
//   } catch (e) {
//     return value;
//   }
// }

//   Widget _buildSummaryCard(String label, String value, Color valueColor,
//       IconData icon, Color iconColor,
//       {String? date}) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               blurRadius: 5,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: iconColor.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, color: iconColor, size: 24),
//             ),
//             SizedBox(height: 8),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text(label,
//                     style: const TextStyle(
//                         fontSize: 10,
//                         color: Colors.grey,
//                         fontWeight: FontWeight.w500)),
//                 Text(
//                   value.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
//                       (Match m) => '${m[1]},'),
//                   style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.bold,
//                       color: valueColor),
//                 ),
//                 if (date != null)
//                   Text(date,
//                       style: const TextStyle(fontSize: 6, color: Colors.grey)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRegistrationForm() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     StatefulBuilder(
//                       builder: (context, setState) {
//                         return Checkbox(
//                           value: _isChecked,
//                           onChanged: (val) {
//                             setState(() {
//                               _isChecked = val ?? false;
//                             });
//                           },
//                         );
//                       },
//                     ),
//                     const SizedBox(width: 0),
//                     Expanded(
//                       child: TextFormField(
//                         style: registrationForm,
//                         decoration: _inputDecoration("Enter Code"),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Name", style: registrationForm),
//                 TextFormField(
//                   style: registrationForm,
//                   decoration: _inputDecoration("Enter Name"),
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Owner Name", style: registrationForm),
//                 TextFormField(
//                   style: registrationForm,
//                   decoration: _inputDecoration("Enter Owner Name"),
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Mobile Number", style: registrationForm),
//                 TextFormField(
//                   style: registrationForm,
//                   keyboardType: TextInputType.phone,
//                   decoration: _inputDecoration("Enter Mobile Number"),
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Mail ID", style: registrationForm),
//                 TextFormField(
//                   style: registrationForm,
//                   keyboardType: TextInputType.emailAddress,
//                   decoration: _inputDecoration("Enter Mail ID"),
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Address", style: registrationForm),
//                 TextFormField(
//                   style: registrationForm,
//                   maxLines: 3,
//                   decoration:
//                       _inputDecoration("Enter your address during leave"),
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   style: registrationForm,
//                   decoration: _inputDecoration("Search MKTG EMP").copyWith(
//                     prefixIcon: const Icon(Icons.search, size: 18),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   style: registrationForm,
//                   decoration: _inputDecoration("Search Tariff Name").copyWith(
//                     prefixIcon: const Icon(Icons.search, size: 18),
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 Center(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text('Request Accepted!')),
//                         );
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF565C95),
//                       minimumSize: const Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                     ),
//                     child: const Text(
//                       "Accept Request",
//                       style: TextStyle(fontSize: 16, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: registrationForm,
//       filled: true,
//       fillColor: Colors.white,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: BorderSide(color: Colors.grey.shade400),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: BorderSide(color: Colors.grey.shade400),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: BorderSide(color: Colors.grey.shade600, width: 1.2),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentData = tabData[widget.currentTab]!;
//     final selectedCard = widget.dashboardCards[_selectedIndex];
//     final selectedValue =
//         formatNumber(getValueFromData(currentData, selectedCard['valueKey']));
//     return Scaffold(
//       body: SizedBox(
//         child: Stack(
//           children: [
//             Positioned(
//               top: 0,
//               left: 0,
//               right: 0,
//               bottom: 0, // Full screen height
//               child: Container(
//                 color: const Color(0xFF565C95),
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 16, top: 40),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           _selectedIndex >= 0 &&
//                                   _selectedIndex < widget.dashboardCards.length
//                               ? Image.asset(
//                                   'assets/max.png',
//                                   width: 28,
//                                   height: 28,
//                                   errorBuilder: (context, error, stackTrace) =>
//                                       const Icon(
//                                     Icons.image_not_supported,
//                                     color: Colors.white,
//                                     size: 48,
//                                   ),
//                                 )
//                               : const Icon(
//                                   Icons.image_not_supported,
//                                   color: Colors.white,
//                                   size: 48,
//                                 ),
//                           SizedBox(width: 8),
//                           Text(
//                             _selectedIndex >= 0 &&
//                                     _selectedIndex <
//                                         widget.dashboardCards.length
//                                 ? widget.dashboardCards[_selectedIndex]['label']
//                                 : 'Select a Tab',
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 120,
//               right: 0,
//               left: 0,
//               bottom: 0,
//               child: SlideInUp(
//                 delay: const Duration(milliseconds: 1200),
//                 duration: const Duration(milliseconds: 600),
//                 from: MediaQuery.of(context).size.height,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.zero,
//                   ),
//                   child: Column(
//                     children: [
//                       cardsWithoutTag(currentData),
//                       SizedBox(height: 16),
//                       Expanded(
//                         child: _selectedIndex == 7
//                             ? _buildRegistrationForm()
//                             : Column(
//                                 children: [
//                                   SizedBox(height: 16),
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 18),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         _buildSummaryCard(
//                                             'Last Month',
//                                             '-139845',
//                                             Colors.black,
//                                             Icons.calendar_today,
//                                             Colors.orange),
//                                         _buildSummaryCard(
//                                             'Today',
//                                             '2211591',
//                                             Colors.black,
//                                             Icons.calendar_today_outlined,
//                                             Colors.green),
//                                         _buildSummaryCard(
//                                           'This Month',
//                                           '2211591',
//                                           Colors.black,
//                                           Icons.calendar_month_sharp,
//                                           Colors.blue,
//                                         ),
//                                         _buildSummaryCard(
//                                           'This Month',
//                                           '2211591',
//                                           Colors.black,
//                                           Icons.calendar_month_sharp,
//                                           Colors.blue,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   const SizedBox(height: 16),

//                                   // reports grid/list view
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 22, vertical: 0),
//                                     child: Row(
//                                       children: [
//                                         Text("01-Aug-2025",
//                                             style: TextStyle(
//                                                 fontWeight: FontWeight.bold,
//                                                 color: Colors.black)),
//                                         SizedBox(width: 5),
//                                         Text("To"),
//                                         SizedBox(width: 5),
//                                         Text(
//                                           "08-Aug-2025",
//                                           style: TextStyle(
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.black),
//                                         ),

//                                         const Spacer(),

//                                         // toggle button
//                                         Center(
//                                           child: Container(
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(30),
//                                               color: Colors.grey[300],
//                                             ),
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 // First icon button
//                                                 GestureDetector(
//                                                   onTap: () => setState(
//                                                       () => selectedIndex = 0),
//                                                   child: Container(
//                                                     padding:
//                                                         const EdgeInsets.all(
//                                                             12),
//                                                     decoration: BoxDecoration(
//                                                       color: selectedIndex == 0
//                                                           ? Colors.indigo
//                                                           : Colors.transparent,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               30),
//                                                     ),
//                                                     child: Icon(
//                                                       Icons
//                                                           .credit_card, // you can replace with your custom icon
//                                                       color: selectedIndex == 0
//                                                           ? Colors.white
//                                                           : Colors.indigo,
//                                                       size: 28,
//                                                     ),
//                                                   ),
//                                                 ),

//                                                 // Second icon button
//                                                 GestureDetector(
//                                                   onTap: () => setState(
//                                                       () => selectedIndex = 1),
//                                                   child: Container(
//                                                     padding:
//                                                         const EdgeInsets.all(
//                                                             12),
//                                                     decoration: BoxDecoration(
//                                                       color: selectedIndex == 1
//                                                           ? Colors.indigo
//                                                           : Colors.transparent,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               30),
//                                                     ),
//                                                     child: Icon(
//                                                       Icons
//                                                           .grid_view, // you can replace with your custom icon
//                                                       color: selectedIndex == 1
//                                                           ? Colors.white
//                                                           : Colors.indigo,
//                                                       size: 28,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                   Expanded(child: _buildReportsData()),
//                                 ],
//                               ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

// Widget _buildReportsData() {
//   if (selectedIndex == 0) {
//     return _buildListView();
//   } else {
//     // return ();
//     return _buildGridView();
//   }
// }

// Widget _buildListView() {
//   return ListView.builder(itemBuilder: (context, index) {
//     return DayReportCard(
//       date: "17-Aug-2025",
//       amount: "12,23409",
//       onTap: _onDayReportTapped,
//     );
//   });
// }

  // void _onDayReportTapped() {
  //   final screenHeight = MediaQuery.of(context).size.height;
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true, // <-- Important for custom height
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (context) {
  //       return SizedBox(
  //         height: screenHeight * .88,
  //         child: DailyReportBottomSheet(
  //           name: "Sekhar",
  //           designation: "CEO",
  //           date: "17-Aug-2025",
  //           totalAmount: "1,23,233",
  //         ),
  //       );
  //     },
  //   );
  // }

  // Widget _buildGridView() {
  //   return GridView.builder(
  //     shrinkWrap: true,
  //     physics: const NeverScrollableScrollPhysics(),
  //     padding: const EdgeInsets.all(16),
  //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //       crossAxisCount: 2,
  //       childAspectRatio: 2.0,
  //       crossAxisSpacing: 10,
  //       mainAxisSpacing: 10,
  //     ),
  //     itemCount: detailData.length,
  //     itemBuilder: (context, index) {
  //       final item = detailData[index];
  //       final amountStr = item['bILLAMOUNT'] ?? '0';
  //       final amount = int.tryParse(amountStr) ?? 0;
  //       final color = amount < 2000000 ? Colors.red : Colors.green;
  //       return Container(
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(10),
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.grey.withOpacity(0.2),
  //               blurRadius: 5,
  //               offset: const Offset(0, 2),
  //             ),
  //           ],
  //           border: Border(
  //             left: BorderSide(
  //               color: color,
  //               width: 5,
  //             ),
  //           ),
  //         ),
  //         padding: const EdgeInsets.all(8),
  //         child: Row(
  //           children: [
  //             Container(
  //               padding: const EdgeInsets.all(16),
  //               decoration: BoxDecoration(
  //                 color: Colors.grey.withOpacity(0.1),
  //                 shape: BoxShape.circle,
  //               ),
  //               child: Icon(Icons.calendar_month_outlined,
  //                   color: Colors.grey, size: 30),
  //             ),
  //             const SizedBox(width: 10),
  //             Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Text(item['bILLDT'] ?? '',
  //                     style: const TextStyle(fontSize: 10, color: Colors.grey)),
  //                 Text(formatNumber(amountStr),
  //                     style: TextStyle(
  //                         fontSize: 14,
  //                         color: color,
  //                         fontWeight: FontWeight.bold)),
  //               ],
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
// }
