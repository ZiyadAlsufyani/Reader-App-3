// import 'package:flutter/material.dart';
// import 'package:reader_app/services/analytics_service.dart';

// class AnalyticsDashboard extends StatefulWidget {
//   const AnalyticsDashboard({super.key});

//   @override
//   State<AnalyticsDashboard> createState() => _AnalyticsDashboardState();
// }

// class _AnalyticsDashboardState extends State<AnalyticsDashboard> {
//   Map<String, dynamic> analyticsData = {};
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadAnalyticsData();
//   }

//   Future<void> _loadAnalyticsData() async {
//     try {
//       final data = await AnalyticsService().getAnalyticsData();
//       setState(() {
//         analyticsData = data;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   String _formatTime(int seconds) {
//     final hours = seconds ~/ 3600;
//     final minutes = (seconds % 3600) ~/ 60;

//     if (hours > 0) {
//       return '${hours}h ${minutes}m';
//     } else if (minutes > 0) {
//       return '${minutes}m';
//     } else {
//       return '${seconds}s';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     final totalReadingTime = analyticsData['totalReadingTime'] ?? 0;
//     final totalBooksRead = analyticsData['totalBooksRead'] ?? 0;
//     final totalLoginDays = analyticsData['totalLoginDays'] ?? 0;
//     final loginDates = List<String>.from(analyticsData['loginDates'] ?? []);

//     return Column(
//       children: [
//         // Header
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Text(
//             'إحصائياتك في القراءة',
//             style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                   color: Theme.of(context).textTheme.titleLarge?.color,
//                   fontWeight: FontWeight.bold,
//                 ),
//           ),
//         ),

//         // Stats Grid
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: GridView.count(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             crossAxisCount: 2,
//             crossAxisSpacing: 12,
//             mainAxisSpacing: 12,
//             childAspectRatio: 1.2,
//             children: [
//               _buildStatCard(
//                 icon: Icons.schedule,
//                 title: 'وقت القراءة الإجمالي',
//                 value: _formatTime(totalReadingTime),
//                 color: Theme.of(context).primaryColor,
//               ),
//               _buildStatCard(
//                 icon: Icons.book,
//                 title: 'الكتب المقروءة',
//                 value: totalBooksRead.toString(),
//                 color: Theme.of(context).colorScheme.secondary,
//               ),
//               _buildStatCard(
//                 icon: Icons.calendar_today,
//                 title: 'أيام الدخول',
//                 value: totalLoginDays.toString(),
//                 color: Theme.of(context).colorScheme.tertiary,
//               ),
//               _buildStatCard(
//                 icon: Icons.trending_up,
//                 title: 'النشاط الأخير',
//                 value: '${loginDates.length} أيام',
//                 subtitle: 'آخر 30 يوم',
//                 color: Theme.of(context).primaryColor,
//               ),
//             ],
//           ),
//         ),

//         const SizedBox(height: 20),

//         // Reading Streak
//         if (loginDates.isNotEmpty) ...[
//           Container(
//             margin: const EdgeInsets.symmetric(horizontal: 16.0),
//             padding: const EdgeInsets.all(16.0),
//             decoration: BoxDecoration(
//               color: Theme.of(context).cardTheme.color,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Theme.of(context).dividerColor),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(Icons.local_fire_department,
//                         color: Theme.of(context).colorScheme.secondary, size: 20),
//                     const SizedBox(width: 8),
//                     Text(
//                       'نشاطك الأخير',
//                       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                             color: Theme.of(context).textTheme.titleMedium?.color,
//                             fontWeight: FontWeight.bold,
//                           ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'دخلت للتطبيق ${loginDates.length} مرة في آخر 30 يوم',
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
//                       ),
//                 ),
//                 const SizedBox(height: 8),
//                 LinearProgressIndicator(
//                   value: loginDates.length / 30,
//                   backgroundColor: Theme.of(context).dividerColor,
//                   valueColor:
//                       AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.secondary),
//                 ),
//               ],
//             ),
//           ),
//         ],

//         const SizedBox(height: 20),

//         // Weekly report button
//         Container(
//           margin: const EdgeInsets.symmetric(horizontal: 16.0),
//           width: double.infinity,
//           child: ElevatedButton.icon(
//             onPressed: () async {
//               await AnalyticsService().generateWeeklyReport();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('تم إنشاء التقرير الأسبوعي بنجاح!'),
//                   backgroundColor: Theme.of(context).primaryColor,
//                 ),
//               );
//             },
//             icon: const Icon(Icons.assessment),
//             label: const Text('إنشاء تقرير أسبوعي'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Theme.of(context).primaryColor,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStatCard({
//     required IconData icon,
//     required String title,
//     required String value,
//     String? subtitle,
//     required Color color,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: color.withOpacity(0.2)),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: color, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 24,
//                 fontSize: 10,
//                 color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.5),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }
