import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';

import 'package:expenseflow/extensions/expenses_extensions.dart';
import 'package:expenseflow/models/expense.dart';
// import 'package:expenseflow/utils/chart_utils.dart';
 
class MonthlyChart extends StatelessWidget {
  final List<Expense> expenses;
  final DateTime startDate;
  final DateTime endDate;

BarChartGroupData makeGroupData(int x, double y, double width) {
  return BarChartGroupData(
    x: x,
    barsSpace: 4,
    barRods: [
      BarChartRodData(
         toY: y,
        width: width,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        ),
        rodStackItems: [
          BarChartRodStackItem(0, 1, CupertinoColors.activeGreen),
        ],
      ),
    ],
  );
}


  const MonthlyChart(
      {super.key,
      required this.expenses,
      required this.startDate,
      required this.endDate});

  Map<int, List<Expense>> get groupedExpenses =>
      expenses.groupMonthly(startDate);

  Widget getTitles(double value, TitleMeta meta) {
    if (value % 5 != 0) {
      return Container();
    }

    const style = TextStyle(
      color: CupertinoColors.systemGrey,
      fontSize: 16,
    );

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 4,
      child: Text("${value.toInt()}", style: style),
    );
  }

  FlTitlesData get titlesData => FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: getTitles,
          ),
        ),
         leftTitles: const AxisTitles (
         sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 55,
          ),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 32),
      height: 147,
      child: BarChart(
        BarChartData(
          barGroups: List.generate(
              groupedExpenses.length,
              (index) => makeGroupData(
                  index, groupedExpenses[index]?.sum() ?? 0.0, 6)),
          titlesData: titlesData,
          gridData: const FlGridData(
            show: true,
            drawVerticalLine: false,
          ),
        ),
      ),
    );
  }
}
