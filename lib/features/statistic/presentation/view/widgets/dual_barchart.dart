import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DualBarChart extends StatelessWidget {
  const DualBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 8001,
          barGroups: _barGroups,
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 2000,
                getTitlesWidget: (value, _) => Text('${value ~/ 1000}k'),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May'];
                  return Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      months[value.toInt()],
                      style: AppTextStyles.darkGrey14w600,
                    ),
                  );
                },
              ),
            ),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(
            show: true,
            verticalInterval: 2000,
            getDrawingVerticalLine: (_) =>
                FlLine(color: Colors.white10, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  List<BarChartGroupData> get _barGroups => [
        _buildGroup(0, 7200, 4500),
        _buildGroup(1, 7200, 4500),
        _buildGroup(2, 7200, 4500),
        _buildGroup(3, 7200, 4500),
        _buildGroup(4, 7600, 4500),
      ];

  BarChartGroupData _buildGroup(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y1,
          width: 12.w,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          color: AppColors.primary,
        ),
        BarChartRodData(
          toY: y2,
          width: 12.w,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          color: const Color(0xff303A6E),
        ),
      ],
      barsSpace: 4,
    );
  }
}
