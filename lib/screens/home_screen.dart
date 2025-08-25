// import 'dart:async';
// import 'package:flutter/material.dart';
// import '../details.dart';
// import '../text_styles.dart';
// import 'home_model.dart';
//
// final GlobalKey _menuKey = GlobalKey();
// final GlobalKey _catListKey = GlobalKey();
//
// class Dashboard extends StatefulWidget {
//   @override
//   _DashboardState createState() => _DashboardState();
// }
//
// class _DashboardState extends State<Dashboard> {
//   String currentTab = 'Today(T)';
//   bool isOSActive = false;
//   bool isSCActive = false;
//
//   final _searchController = TextEditingController();
//   final _searchControllerFocusNode = FocusNode();
//
//   final List<Map<String, dynamic>> dashboardCards = [
//     {
//       'icon': Icons.business,
//       'label': 'Business',
//       'valueKey': 'bUSINESS',
//       'color': Color(0xFF814DF5).withOpacity(0.1),
//       'iconColor': Color(0xFF814DF5),
//     },
//     {
//       'icon': Icons.account_balance,
//       'label': 'Deposits',
//       'valueKey': 'dEPOSITS',
//       'color': Color(0xFFFAB60D).withOpacity(0.1),
//       'iconColor': Color(0xFFFAB60D),
//     },
//     {
//       'icon': Icons.inventory_2,
//       'label': 'Intrv Purchase',
//       'valueKey': 'iNVENTORYPURCHASE',
//       'color': Color(0xFF18DCFF).withOpacity(0.1),
//       'iconColor': Color(0xFF18DCFF),
//     },
//     {
//       'icon': Icons.construction,
//       'label': 'Intrv Consumption',
//       'valueKey': 'iNVENTORYCONSUMPTION',
//       'color': Color(0xFF79C430).withOpacity(0.1),
//       'iconColor': Color(0xFF79C430),
//     },
//     {
//       'icon': Icons.add_business,
//       'label': 'Add Franchise',
//       'valueKey': null,
//       'color': Color(0xFF3B52BA).withOpacity(0.1),
//       'iconColor': Color(0xFF3B52BA),
//     },
//     {
//       'icon': Icons.description,
//       'label': 'Report',
//       'valueKey': null,
//       'color': Color(0xFF00BFD9).withOpacity(0.1),
//       'iconColor': Color(0xFF00BFD9),
//     },
//   ];
//
//   final List<Map<String, dynamic>> dashboardCardsStatic = [
//     {
//       'icon': Icons.people,
//       'label': 'Clients Count',
//       'valueKey': 'tOTAL',
//       'color': Color(0xFFFF0404).withOpacity(0.1),
//       'iconColor': Color(0xFFFF0404),
//     },
//     {
//       'icon': Icons.trending_up,
//       'label': 'Avg. Business',
//       'valueKey': 'aVGBUSINESS',
//       'color': Color(0xFF009C88).withOpacity(0.1),
//       'iconColor': Color(0xFF009C88),
//     },
//     {
//       'icon': Icons.bar_chart,
//       'label': 'Avg.Deposits',
//       'valueKey': 'aVGDEPOSITS',
//       'color': Color(0xFFFD1F82).withOpacity(0.1),
//       'iconColor': Color(0xFFFD1F82),
//     },
//   ];
//
//   final List<Map<String, dynamic>> bottomButtons = [
//     {
//       'label': 'OutStanding',
//       'color': Color(0xFF79C340).withOpacity(0.6),
//       'value': '123',
//     },
//     {
//       'label': 'Sample Count',
//       'color': Color(0xFF814DF5).withOpacity(0.6),
//       'value': '456',
//     },
//     {
//       'label': 'Recent Payments',
//       'color': Color(0xFFFBA60D).withOpacity(0.6),
//       'value': '',
//     },
//   ];
//
//   get timeStyle => null;
//
//   Widget _buildCardDynamic(int index) {
//     final card = dashboardCards[index];
//
//     return Hero(
//       tag: "card_$index",
//       child: Material(
//         color: Colors.transparent,
//         child: GestureDetector(
//           onTap: () {
//             _searchControllerFocusNode.unfocus();
//             Navigator.push(
//               context,
//               PageRouteBuilder(
//                 transitionDuration: const Duration(milliseconds: 800),
//                 pageBuilder: (_, __, ___) => DetailsPage(
//                   items: dashboardCards,
//                   tabIndex: index,
//                 ),
//               ),
//             );
//           },
//           child: _buildCardContent(
//             card['icon'],
//             card['color'],
//             card['iconColor'],
//             card['label'],
//             getValueFromData(
//               tabData[currentTab]!,
//               card['valueKey'],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCardStatic(int index) {
//     final card = dashboardCardsStatic[index];
//
//     return Material(
//       color: Colors.transparent,
//       child: GestureDetector(
//         onTap: () {
//           _searchControllerFocusNode.unfocus();
//         },
//         child: _buildCardContent(
//           card['icon'],
//           card['color'],
//           card['iconColor'],
//           card['label'],
//           getValueFromData(
//             tabData[currentTab]!,
//             card['valueKey'],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void onTabClick(String tab) {
//     if (tab == "Recent Payments") {
//       showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         backgroundColor: Colors.white,
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//         ),
//         builder: (context) {
//           final items = <Map<String, String>>[
//             {"code": "TS421", "amount": "500.00"},
//             {"code": "TS138", "amount": "3,500.00"},
//             {"code": "TS731", "amount": "1,625.00"},
//             {"code": "TS572", "amount": "1,000.00"},
//             {"code": "TS171", "amount": "10,000.00"},
//             {"code": "TS272", "amount": "300.00"},
//             {"code": "TS393", "amount": "800.00"},
//           ];
//
//           return SafeArea(
//             top: false,
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 maxHeight: MediaQuery.of(context).size.height * 0.6,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: const [
//                         SizedBox(width: 8),
//                         Icon(Icons.payment, color: Color(0xFFFBA60D)),
//                         SizedBox(width: 8),
//                         Text(
//                           'Recent Payments',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 20,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: items.length,
//                         itemBuilder: (context, index) {
//                           final code = items[index]["code"]!;
//                           final amount = items[index]["amount"]!;
//                           final bool shade = index.isOdd;
//
//                           return Container(
//                             color: shade
//                                 ? const Color(0xFF18DCFF).withOpacity(0.1)
//                                 : null,
//                             child: ListTile(
//                               dense: true,
//                               title: Text(
//                                 code,
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                               trailing: RichText(
//                                 text: TextSpan(
//                                   children: [
//                                     const TextSpan(
//                                       text: "₹",
//                                       style: TextStyle(
//                                         color: Colors.grey,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                     TextSpan(
//                                       text: amount,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//     } else if (tab == "OutStanding") {
//       setState(() {
//         isOSActive = !isOSActive;
//       });
//     } else if (tab == "Sample Count") {
//       setState(() {
//         isSCActive = !isSCActive;
//       });
//     }
//   }
//
//   Widget buildTab({
//     required String label,
//     required bool isActive,
//     required String value,
//     required Color color,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         _searchControllerFocusNode.unfocus();
//         onTabClick(label);
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 800),
//         curve: Curves.easeInOut,
//         width: 108,
//         height: 65,
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: color,
//             width: 1,
//           ),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Center(
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               // Label - stays slightly visible above
//               AnimatedPositioned(
//                 duration: const Duration(milliseconds: 800),
//                 curve: Curves.easeInOut,
//                 top: isActive ? 8 : 20, // move label up when active
//                 left: 0,
//                 right: 0,
//                 child: AnimatedDefaultTextStyle(
//                   duration: const Duration(milliseconds: 800),
//                   curve: Curves.easeInOut,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 12,
//                     color: isActive
//                         ? Colors.grey
//                             .withOpacity(0.6) // faint when value is active
//                         : color, // full color when inactive
//                   ),
//                   child: Text(
//                     label,
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),
//
//               // Value - fades in below label
//               AnimatedPositioned(
//                 duration: const Duration(milliseconds: 800),
//                 curve: Curves.easeInOut,
//                 top: isActive ? 28 : 40, // appear below label
//                 left: 0,
//                 right: 0,
//                 child: AnimatedOpacity(
//                   duration: const Duration(milliseconds: 800),
//                   opacity: isActive ? 1.0 : 0.0,
//                   curve: Curves.easeInOut,
//                   child: Text(
//                     value,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   String formatNumber(String? value) {
//     if (value == null || value.isEmpty) return '';
//     try {
//       String cleanedValue = value.replaceAll(',', '');
//       double num = double.tryParse(cleanedValue) ?? 0.0;
//       if (num == num.floorToDouble()) {
//         return num.toInt().toString().replaceAllMapped(
//             RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
//       }
//       return value;
//     } catch (e) {
//       return value ?? '';
//     }
//   }
//
//   String? getValueFromData(Data data, String? key) {
//     if (key == null) return null;
//     switch (key) {
//       case 'bUSINESS':
//         return data.bUSINESS?.toString();
//       case 'dEPOSITS':
//         return data.dEPOSITS?.toString();
//       case 'aVGBUSINESS':
//         return data.aVGBUSINESS?.toString();
//       case 'aVGDEPOSITS':
//         return data.aVGDEPOSITS?.toString();
//       case 'iNVENTORYPURCHASE':
//         return data.iNVENTORYPURCHASE?.toString();
//       case 'iNVENTORYCONSUMPTION':
//         return data.iNVENTORYCONSUMPTION?.toString();
//       case 'tOTAL':
//         return data.tOTAL?.toString();
//       default:
//         return null;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     Data currentData = tabData[currentTab]!;
//
//     return GestureDetector(
//       onTap: () {
//         _searchControllerFocusNode.unfocus();
//       },
//       child: Scaffold(
//         // backgroundColor: Colors.grey.shade100,
//         appBar: AppBar(
//           toolbarHeight: 80,
//           leadingWidth: 200,
//           leading: Row(
//             children: [
//               const SizedBox(width: 8),
//               Image.asset(
//                 'assets/max.png',
//                 width: 56,
//                 height: 56,
//                 color: Colors.white,
//                 fit: BoxFit.cover,
//               ),
//               const SizedBox(width: 4),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text('HealMax', style: appBarTitleStyle),
//                   Row(
//                     children: [
//                       const Icon(Icons.person, color: Colors.white70, size: 16),
//                       const SizedBox(width: 4),
//                       Text('V shekar', style: userNameStyle),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           actions: [
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 Positioned(
//                   right: 30,
//                   top: -9,
//                   child: Container(
//                     padding: const EdgeInsets.all(1),
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Text(
//                         '+22',
//                         style: TextStyle(color: Color(0xFF565C95)),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   right: 20,
//                   top: -9,
//                   child: Container(
//                     padding: const EdgeInsets.all(1),
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Text(
//                         '+22',
//                         style: TextStyle(color: Color(0xFF565C95)),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   right: 10,
//                   top: -9,
//                   child: Container(
//                     padding: const EdgeInsets.all(1),
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Text(
//                         '+22',
//                         style: TextStyle(color: Color(0xFF565C95)),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   right: 1,
//                   top: -9,
//                   child: Container(
//                     padding: const EdgeInsets.all(1),
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: const BoxDecoration(
//                         color: Color(0xFF565C95),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Text(
//                         '+22',
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 10),
//               child: IconButton(
//                 key: _menuKey,
//                 icon: const Icon(Icons.menu, color: Colors.white, size: 38),
//                 onPressed: () async {
//                   final RenderBox button =
//                       _menuKey.currentContext!.findRenderObject() as RenderBox;
//                   final RenderBox overlay = Overlay.of(context)
//                       .context
//                       .findRenderObject() as RenderBox;
//
//                   final buttonSize = button.size;
//                   final buttonPosition =
//                       button.localToGlobal(Offset.zero, ancestor: overlay);
//
//                   final RelativeRect position = RelativeRect.fromLTRB(
//                     buttonPosition.dx,
//                     buttonPosition.dy + buttonSize.height,
//                     overlay.size.width - (buttonPosition.dx + buttonSize.width),
//                     overlay.size.height -
//                         (buttonPosition.dy + buttonSize.height),
//                   );
//
//                   await showMenu(
//                     context: context,
//                     position: position,
//                     color: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                       side: const BorderSide(color: Colors.white),
//                     ),
//                     items: [
//                       PopupMenuItem(
//                         value: 'logout',
//                         child: ListTile(
//                           leading: const Icon(Icons.exit_to_app),
//                           title: const Text('Log Out'),
//                           onTap: () {
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(content: Text('Logged out')),
//                             );
//                           },
//                         ),
//                       ),
//                       PopupMenuItem(
//                         value: 'version',
//                         child: ListTile(
//                           leading: const Icon(Icons.info_outline),
//                           title: const Text('Latest Version 1.0'),
//                           onTap: () {
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                   content: Text('Latest Version: 1.0')),
//                             );
//                           },
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//         body: SafeArea(
//           child: ListView(
//             clipBehavior: Clip.hardEdge,
//             padding: const EdgeInsets.all(8),
//             children: [
//               ///Tabbar ui
//               Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 2, horizontal: 2),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           _buildTab('Today(T)'),
//                           _buildTab('T-1'),
//                           _buildTab('LM'),
//                           _buildTab('MTD'),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 5),
//                   Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       color: Colors.white70,
//                       shape: BoxShape.circle,
//                     ),
//                     child: IconButton(
//                       icon: const Icon(Icons.calendar_today,
//                           color: Colors.black, size: 20),
//                       onPressed: () {},
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//
//               ///Dates
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(currentData.dATERANGE ?? '07-Aug-2025',
//                       style: dateStyle),
//                   Row(
//                     children: [
//                       Text(currentData.lASTREFRESHDT ?? '1 hr ago',
//                           style: timeStyle),
//                       const SizedBox(width: 8),
//                       Container(
//                         width: 32,
//                         height: 32,
//                         decoration: BoxDecoration(
//                           color: Colors.white70,
//                           shape: BoxShape.circle,
//                         ),
//                         child: IconButton(
//                           icon: const Icon(Icons.refresh,
//                               color: Colors.black, size: 18),
//                           onPressed: () {},
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               TextField(
//                 controller: _searchController,
//                 focusNode: _searchControllerFocusNode,
//                 autofocus: false,
//                 decoration: InputDecoration(
//                   hintText: 'Search client code...',
//                   hintStyle: searchStyle,
//                   suffixIcon: const Icon(Icons.search, color: Colors.grey),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: BorderSide.none,
//                   ),
//                   filled: true,
//                   fillColor: Colors.white,
//                 ),
//               ),
//               const SizedBox(height: 8),
//
//               // dynamic GridView
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Material(
//                   color: Colors.white,
//                   child: Column(
//                     children: [
//                       GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 3,
//                         ),
//                         itemCount: dashboardCards.length,
//                         itemBuilder: (context, index) {
//                           return _buildCardDynamic(index);
//                         },
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 40),
//                         child: Divider(
//                           height: 0,
//                           color: Colors.grey.shade200,
//                         ),
//                       ),
//                       GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 3,
//                         ),
//                         itemCount: dashboardCardsStatic.length,
//                         itemBuilder: (context, index) {
//                           return _buildCardStatic(index);
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Container(
//                 width: 320,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 padding: const EdgeInsets.all(8),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: bottomButtons.asMap().entries.map((entry) {
//                     final button = entry.value;
//                     final isActive = button['label'] == 'OutStanding'
//                         ? isOSActive
//                         : button['label'] == 'Sample Count'
//                             ? isSCActive
//                             : false;
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 6),
//                       child: buildTab(
//                         label: button['label'],
//                         isActive: isActive,
//                         value: button['value'],
//                         color: button['color'],
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//               const SizedBox(height: 8),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTab(String text) {
//     bool isSelected = currentTab == text;
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           currentTab = text;
//           tabData[currentTab]!.fLAG = text
//               .substring(
//                   0, text.indexOf('(') > 0 ? text.indexOf('(') : text.length)
//               .trim();
//         });
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//         decoration: BoxDecoration(
//           color: isSelected ? Theme.of(context).primaryColor : Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected ? Colors.transparent : Colors.white70,
//           ),
//         ),
//         child: Text(
//           text,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black,
//             fontWeight: FontWeight.w500,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCardContent(
//     IconData icon,
//     Color bgColor,
//     Color iconColor,
//     String label,
//     String? value,
//   ) {
//     return Center(
//       child: Material(
//         color: Colors.transparent,
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Material(
//                 color: Colors.transparent,
//                 child: Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: bgColor,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(icon, size: 24, color: iconColor),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 label,
//                 style: labelStyle,
//                 textAlign: TextAlign.center,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 4),
//               SizedBox(
//                 height: 20,
//                 child: value != null
//                     ? Text(
//                         formatNumber(value),
//                         style: numberStyle,
//                         textAlign: TextAlign.center,
//                         overflow: TextOverflow.ellipsis,
//                       )
//                     : const SizedBox.shrink(),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:design/sales_manager/sales_manager.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../details.dart';
import '../text_styles.dart';
import 'home_model.dart';

final GlobalKey _menuKey = GlobalKey();
final GlobalKey _catListKey = GlobalKey();

class Dashboard extends StatefulWidget {
  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String currentTab = 'Today(T)';
  bool isOSActive = false;
  bool isSCActive = false;

  final _searchController = TextEditingController();
  final _searchControllerFocusNode = FocusNode();
  List<String> _recentSearches = [];

  //Size of the circle
  final double circleSize = 28.0;

  final List<Map<String, dynamic>> dashboardCards = [
    {
      'icon': Icons.business,
      'label': 'Business',
      'valueKey': 'bUSINESS',
      'color': Color(0xFF814DF5).withOpacity(0.1),
      'iconColor': Color(0xFF814DF5),
    },
    {
      'icon': Icons.account_balance,
      'label': 'Deposits',
      'valueKey': 'dEPOSITS',
      'color': Color(0xFFFAB60D).withOpacity(0.1),
      'iconColor': Color(0xFFFAB60D),
    },
    {
      'icon': Icons.inventory_2,
      'label': 'Intrv Purchase',
      'valueKey': 'iNVENTORYPURCHASE',
      'color': Color(0xFF18DCFF).withOpacity(0.1),
      'iconColor': Color(0xFF18DCFF),
    },
    {
      'icon': Icons.construction,
      'label': 'Intrv Consumption',
      'valueKey': 'iNVENTORYCONSUMPTION',
      'color': Color(0xFF79C430).withOpacity(0.1),
      'iconColor': Color(0xFF79C430),
    },
    {
      'icon': Icons.add_business,
      'label': 'Add Franchise',
      'valueKey': null,
      'color': Color(0xFF3B52BA).withOpacity(0.1),
      'iconColor': Color(0xFF3B52BA),
    },
    {
      'icon': Icons.description,
      'label': 'Report',
      'valueKey': null,
      'color': Color(0xFF00BFD9).withOpacity(0.1),
      'iconColor': Color(0xFF00BFD9),
    },
  ];

  final List<Map<String, dynamic>> dashboardCardsStatic = [
    {
      'icon': Icons.people,
      'label': 'Clients Count',
      'valueKey': 'tOTAL',
      'color': Color(0xFFFF0404).withOpacity(0.1),
      'iconColor': Color(0xFFFF0404),
    },
    {
      'icon': Icons.trending_up,
      'label': 'Avg. Business',
      'valueKey': 'aVGBUSINESS',
      'color': Color(0xFF009C88).withOpacity(0.1),
      'iconColor': Color(0xFF009C88),
    },
    {
      'icon': Icons.bar_chart,
      'label': 'Avg.Deposits',
      'valueKey': 'aVGDEPOSITS',
      'color': Color(0xFFFD1F82).withOpacity(0.1),
      'iconColor': Color(0xFFFD1F82),
    },
  ];

  final List<Map<String, dynamic>> bottomButtons = [
    {
      'label': 'OutStanding',
      'color': Color(0xFF79C340).withOpacity(0.6),
      'value': '123',
    },
    {
      'label': 'Sample Count',
      'color': Color(0xFF814DF5).withOpacity(0.6),
      'value': '456',
    },
    {
      'label': 'Recent Payments',
      'color': Color(0xFFFBA60D).withOpacity(0.6),
      'value': '',
    },
  ];

  get timeStyle => null;

  @override
  void initState() {
    super.initState();
    _loadRecentSearches();
  }

  // Load recent searches from SharedPreferences
  Future<void> _loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _recentSearches = prefs.getStringList('recent_searches') ?? [];
    });
  }

  // Save search to recent searches
  Future<void> _saveRecentSearch(String searchText) async {
    if (searchText.trim().isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    List<String> searches = prefs.getStringList('recent_searches') ?? [];

    // Remove if already exists to avoid duplicates
    searches.remove(searchText);
    // Add to beginning of list
    searches.insert(0, searchText);
    // Keep only last 10 searches
    if (searches.length > 10) {
      searches = searches.sublist(0, 10);
    }

    await prefs.setStringList('recent_searches', searches);
    setState(() {
      _recentSearches = searches;
    });
  }

  // Clear all recent searches
  Future<void> _clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('recent_searches');
    setState(() {
      _recentSearches = [];
    });
  }

  // Navigate to full screen search
  void _openFullScreenSearch(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => _FullScreenSearchPage(
          searchController: _searchController,
          recentSearches: _recentSearches,
          onSearch: _saveRecentSearch,
          onClearRecent: _clearRecentSearches,
        ),
        transitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, -1.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return GestureDetector(
      onTap: () => _openFullScreenSearch(context),
      child: AbsorbPointer(
        child: TextField(
          controller: _searchController,
          focusNode: _searchControllerFocusNode,
          autofocus: false,
          decoration: InputDecoration(
            hintText: 'Search client code...',
            hintStyle: searchStyle,
            suffixIcon: const Icon(Icons.search, color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildCardDynamic(int index) {
    final card = dashboardCards[index];

    return Hero(
      tag: "card_$index",
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: () {
            _searchControllerFocusNode.unfocus();
            Navigator.push(
              context,
              PageRouteBuilder(
                transitionDuration: const Duration(milliseconds: 800),
                pageBuilder: (_, __, ___) => DetailsPage(
                  items: dashboardCards,
                  tabIndex: index,
                ),
              ),
            );
          },
          child: _buildCardContent(
            card['icon'],
            card['color'],
            card['iconColor'],
            card['label'],
            getValueFromData(
              tabData[currentTab]!,
              card['valueKey'],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardStatic(int index) {
    final card = dashboardCardsStatic[index];

    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: () {
          _searchControllerFocusNode.unfocus();
        },
        child: _buildCardContent(
          card['icon'],
          card['color'],
          card['iconColor'],
          card['label'],
          getValueFromData(
            tabData[currentTab]!,
            card['valueKey'],
          ),
        ),
      ),
    );
  }

  void onTabClick(String tab) {
    if (tab == "Recent Payments") {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (context) {
          final items = <Map<String, String>>[
            {"code": "TS421", "amount": "500.00"},
            {"code": "TS138", "amount": "3,500.00"},
            {"code": "TS731", "amount": "1,625.00"},
            {"code": "TS572", "amount": "1,000.00"},
            {"code": "TS171", "amount": "10,000.00"},
            {"code": "TS272", "amount": "300.00"},
            {"code": "TS393", "amount": "800.00"},
          ];

          return SafeArea(
            top: false,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.6,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        SizedBox(width: 8),
                        Icon(Icons.payment, color: Color(0xFFFBA60D)),
                        SizedBox(width: 8),
                        Text(
                          'Recent Payments',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final code = items[index]["code"]!;
                          final amount = items[index]["amount"]!;
                          final bool shade = index.isOdd;

                          return Container(
                            color: shade
                                ? const Color(0xFF18DCFF).withOpacity(0.1)
                                : null,
                            child: ListTile(
                              dense: true,
                              title: Text(
                                code,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              trailing: RichText(
                                text: TextSpan(
                                  children: [
                                    const TextSpan(
                                      text: "₹",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                    TextSpan(
                                      text: amount,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    } else if (tab == "OutStanding") {
      setState(() {
        isOSActive = !isOSActive;
      });
    } else if (tab == "Sample Count") {
      setState(() {
        isSCActive = !isSCActive;
      });
    }
  }

  Widget buildTab({
    required String label,
    required bool isActive,
    required String value,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        _searchControllerFocusNode.unfocus();
        onTabClick(label);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        width: 140,
        height: 65,
        decoration: BoxDecoration(
          border: Border.all(
            color: color,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Label - stays slightly visible above
              AnimatedPositioned(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                top: isActive ? 8 : 20, // move label up when active
                left: 0,
                right: 0,
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: isActive
                        ? Colors.grey
                        .withOpacity(0.6) // faint when value is active
                        : color, // full color when inactive
                  ),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              // Value - fades in below label
              AnimatedPositioned(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                top: isActive ? 28 : 40, // appear below label
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 800),
                  opacity: isActive ? 1.0 : 0.0,
                  curve: Curves.easeInOut,
                  child: Text(
                    value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String formatNumber(String? value) {
    if (value == null || value.isEmpty) return '';
    try {
      String cleanedValue = value.replaceAll(',', '');
      double num = double.tryParse(cleanedValue) ?? 0.0;
      if (num == num.floorToDouble()) {
        return num.toInt().toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
      }
      return value;
    } catch (e) {
      return value ?? '';
    }
  }

  String? getValueFromData(Data data, String? key) {
    if (key == null) return null;
    switch (key) {
      case 'bUSINESS':
        return data.bUSINESS?.toString();
      case 'dEPOSITS':
        return data.dEPOSITS?.toString();
      case 'aVGBUSINESS':
        return data.aVGBUSINESS?.toString();
      case 'aVGDEPOSITS':
        return data.aVGDEPOSITS?.toString();
      case 'iNVENTORYPURCHASE':
        return data.iNVENTORYPURCHASE?.toString();
      case 'iNVENTORYCONSUMPTION':
        return data.iNVENTORYCONSUMPTION?.toString();
      case 'tOTAL':
        return data.tOTAL?.toString();
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    Data currentData = tabData[currentTab]!;

    return GestureDetector(
      onTap: () {
        _searchControllerFocusNode.unfocus();
      },
      child: Scaffold(
        // backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          toolbarHeight: 80,
          leadingWidth: 200,
          leading: Row(
            children: [
              const SizedBox(width: 8),
              Image.asset(
                'assets/max.png',
                width: 56,
                height: 56,
                color: Colors.white,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 4),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('HealMax', style: appBarTitleStyle),
                  Row(
                    children: [
                      const Icon(Icons.person, color: Colors.white70, size: 16),
                      const SizedBox(width: 4),
                      Text('V shekar', style: userNameStyle),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 0), // match IconButton padding
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SalesManager()),
                  );
                },
                child: SizedBox(
                  width: 45,
                  height: 45,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center, // center align inside SizedBox
                    children: [
                      Positioned(
                        right: 30,
                        top: 0,
                        child: _buildCircle("+22", Colors.grey.shade300, const Color(0xFF565C95), circleSize),
                      ),
                      Positioned(
                        right: 20,
                        top: 0,
                        child: _buildCircle("+22", Colors.grey.shade300, const Color(0xFF565C95), circleSize),
                      ),
                      Positioned(
                        right: 10,
                        top: 0,
                        child: _buildCircle("+22", Color(0xFF565C95), Colors.white, circleSize),
                      ),

                      // Positioned(
                      //   right: 30,
                      //   top: 0, // removed -9
                      //   child: _buildCircle("+22", Colors.grey.shade300, const Color(0xFF565C95)),
                      // ),
                      // Positioned(
                      //   right: 20,
                      //   top: 0,
                      //   child: _buildCircle("+22", Colors.grey.shade300, const Color(0xFF565C95)),
                      // ),
                      // Positioned(
                      //   right: 10,
                      //   top: 0,
                      //   child: _buildCircle("+22", Colors.grey.shade300, const Color(0xFF565C95)),
                      // ),
                      // Positioned(
                      //   right: 1,
                      //   top: 0,
                      //   child: _buildCircle("+22", const Color(0xFF565C95), Colors.white),
                      // ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 5, right: 5),
              child: IconButton(
                key: _menuKey,
                icon: const Icon(Icons.menu, color: Colors.white, size: 37),
                onPressed: () async {
                  final RenderBox button = _menuKey.currentContext!.findRenderObject() as RenderBox;
                  final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

                  final buttonSize = button.size;
                  final buttonPosition = button.localToGlobal(Offset.zero, ancestor: overlay);

                  final RelativeRect position = RelativeRect.fromLTRB(
                    buttonPosition.dx,
                    buttonPosition.dy + buttonSize.height,
                    overlay.size.width - (buttonPosition.dx + buttonSize.width),
                    overlay.size.height - (buttonPosition.dy + buttonSize.height),
                  );

                  await showMenu(
                    context: context,
                    position: position,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: Colors.white),
                    ),
                    items: [
                      PopupMenuItem(
                        value: 'logout',
                        child: ListTile(
                          leading: const Icon(Icons.exit_to_app),
                          title: const Text('Log Out'),
                          onTap: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Logged out')),
                            );
                          },
                        ),
                      ),
                      PopupMenuItem(
                        value: 'version',
                        child: ListTile(
                          leading: const Icon(Icons.info_outline),
                          title: const Text('Latest Version 1.0'),
                          onTap: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Latest Version: 1.0')),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],

        ),
        body: SafeArea(
          child: ListView(
            clipBehavior: Clip.hardEdge,
            padding: const EdgeInsets.all(8),
            children: [
              ///Tabbar ui
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildTab('Today(T)'),
                          _buildTab('T-1'),
                          _buildTab('LM'),
                          _buildTab('MTD'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.calendar_today,
                          color: Colors.grey, size: 18),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              ///Dates
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(currentData.dATERANGE ?? '07-Aug-2025',
                      style: dateStyle),
                  Row(
                    children: [
                      Text(currentData.lASTREFRESHDT ?? '1 hr ago',
                          style: TextStyle(color: Colors.grey,fontSize: 13)),
                      const SizedBox(width: 8),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.refresh,
                              color: Colors.grey, size: 18),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Search Field with full screen functionality
              _buildSearchField(),
              const SizedBox(height: 8),

              // dynamic GridView
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Material(
                  color: Colors.white,
                  child: Column(
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                        ),
                        itemCount: dashboardCards.length,
                        itemBuilder: (context, index) {
                          return _buildCardDynamic(index);
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Divider(
                          height: 0,
                          color: Colors.grey.shade100,
                        ),
                      ),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                        ),
                        itemCount: dashboardCardsStatic.length,
                        itemBuilder: (context, index) {
                          return _buildCardStatic(index);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 320,
                height: 97,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: bottomButtons.asMap().entries.map((entry) {
                    final button = entry.value;
                    final isActive = button['label'] == 'OutStanding'
                        ? isOSActive
                        : button['label'] == 'Sample Count'
                        ? isSCActive
                        : false;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: buildTab(
                        label: button['label'],
                        isActive: isActive,
                        value: button['value'],
                        color: button['color'],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String text) {
    bool isSelected = currentTab == text;
    return GestureDetector(
      onTap: () {
        setState(() {
          currentTab = text;
          tabData[currentTab]!.fLAG = text
              .substring(
              0, text.indexOf('(') > 0 ? text.indexOf('(') : text.length)
              .trim();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white70,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildCardContent(
      IconData icon,
      Color bgColor,
      Color iconColor,
      String label,
      String? value,
      ) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Material(
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 24, color: iconColor),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: labelStyle,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 20,
                child: value != null
                    ? Text(
                  formatNumber(value),
                  style: numberStyle,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildCircle(String text, Color bgColor, Color textColor, double size) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Container(
        width: size - 4, // Adjust for border/padding
        height: size - 4,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: size * 0.36, // font scales with circle size
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

}

class _FullScreenSearchPage extends StatefulWidget {
  final TextEditingController searchController;
  final List<String> recentSearches;
  final Function(String) onSearch;
  final VoidCallback onClearRecent;

  const _FullScreenSearchPage({
    Key? key,
    required this.searchController,
    required this.recentSearches,
    required this.onSearch,
    required this.onClearRecent,
  }) : super(key: key);

  @override
  _FullScreenSearchPageState createState() => _FullScreenSearchPageState();
}

class _FullScreenSearchPageState extends State<_FullScreenSearchPage> {
  late TextEditingController _localSearchController;
  late FocusNode _localFocusNode;

  @override
  void initState() {
    super.initState();
    _localSearchController = TextEditingController(text: widget.searchController.text);
    _localFocusNode = FocusNode();

    // Auto focus when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _localFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _localSearchController.dispose();
    _localFocusNode.dispose();
    super.dispose();
  }

  void _performSearch() {
    String searchText = _localSearchController.text.trim();
    if (searchText.isNotEmpty) {
      widget.onSearch(searchText);
      widget.searchController.text = ''; // Clear the parent controller
      _localSearchController.text = ''; // Clear the local controller
      Navigator.of(context).pop();
      print('Searching for: $searchText');
    }
  }

  void _selectRecentSearch(String searchText) {
    _localSearchController.text = searchText;
    _performSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Search Bar
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _localSearchController,
                      focusNode: _localFocusNode,
                      autofocus: true,
                      onSubmitted: (_) => _performSearch(),
                      decoration: const InputDecoration(
                        hintText: 'Search client code...',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  IconButton(
                    onPressed: _performSearch,
                    icon: const Icon(Icons.search, color: Colors.blue),
                  ),
                ],
              ),
            ),

            // Main content with scrollable recent searches
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Empty space to push recent searches down (optional)
                    const SizedBox(height: 16),

                    // Recent Searches Section
                    if (widget.recentSearches.isNotEmpty) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16.0),
                        // Constrain height to prevent overflow
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.4, // Limit to 40% of screen height
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Recent Searches',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    widget.onClearRecent();
                                    setState(() {});
                                  },
                                  child: const Text(
                                    'Clear All',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            // Scrollable list of recent searches
                            Expanded(
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemCount: widget.recentSearches.length,
                                itemBuilder: (context, index) {
                                  final search = widget.recentSearches[index];
                                  return ListTile(
                                    leading: const Icon(Icons.history, color: Colors.grey),
                                    title: Text(search),
                                    onTap: () => _selectRecentSearch(search),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.call_made, color: Colors.grey, size: 16),
                                      onPressed: () => _selectRecentSearch(search),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Additional padding for keyboard
                    SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}