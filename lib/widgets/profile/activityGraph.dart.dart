import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class MonthlyActivityGraph extends StatelessWidget {
  const MonthlyActivityGraph({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BarChartGroupData> barGroups = List.generate(7, (index) {
      return BarChartGroupData(x: index, barRods: [
        BarChartRodData(
          toY: (index + 1) * 2.0,
          width: 18,
          borderRadius: BorderRadius.circular(4),
        )
      ]);
    });

    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 28),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = [
                    'Mon',
                    'Tue',
                    'Wed',
                    'Thu',
                    'Fri',
                    'Sat',
                    'Sun'
                  ];
                  return Text(days[value.toInt() % 7]);
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: barGroups,
        ),
      ),
    );
  }
}
