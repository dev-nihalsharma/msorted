import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/colors.dart';

class CustomLineChart extends StatefulWidget {
  const CustomLineChart({super.key, required this.viewBy, required this.dataSpots});

  final String viewBy;
  final List<FlSpot> dataSpots;

  @override
  State<CustomLineChart> createState() => _LineChartSample2State();
}

class _LineChartSample2State extends State<CustomLineChart> {
  List<Color> gradientColors = [
    ColorPalate.secondaryColor.withOpacity(0.6),
    ColorPalate.secondaryColor,
  ];

  bool showAvg = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.5,
          child: Padding(
            padding: const EdgeInsets.all(0),
            child: LineChart(
              mainData(),
            ),
          ),
        ),
      ],
    );
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    final style = Theme.of(context)
        .textTheme
        .labelLarge!
        .copyWith(color: ColorPalate.subHeading, fontWeight: FontWeight.bold, fontSize: 10);
    Widget text;

    if (widget.viewBy == 'month') {
      switch (value.toInt()) {
        case 0:
          widget.viewBy == 'month' ? text = Text('JAN', style: style) : text = Text('Week 1', style: style);
          break;

        case 1:
          widget.viewBy == 'month' ? text = Text('FEB', style: style) : text = Text('', style: style);
          break;
        case 2:
          widget.viewBy == 'month' ? text = Text('MAR', style: style) : text = Text('', style: style);
          break;
        case 3:
          widget.viewBy == 'month' ? text = Text('APR', style: style) : text = Text('', style: style);
          break;
        case 4:
          widget.viewBy == 'month' ? text = Text('MAY', style: style) : text = Text('Week 2', style: style);
          break;
        case 5:
          widget.viewBy == 'month' ? text = Text('JUN', style: style) : text = Text('', style: style);
          break;
        case 6:
          widget.viewBy == 'month' ? text = Text('JUL', style: style) : text = Text('', style: style);
          break;
        case 7:
          widget.viewBy == 'month' ? text = Text('AUG', style: style) : text = Text('Week 3', style: style);
          break;
        case 8:
          widget.viewBy == 'month' ? text = Text('SEP', style: style) : text = Text('', style: style);
          break;
        case 9:
          widget.viewBy == 'month' ? text = Text('OCT', style: style) : text = Text('', style: style);
          break;
        case 10:
          widget.viewBy == 'month' ? text = Text('NOV', style: style) : text = Text('', style: style);
          break;
        case 11:
          widget.viewBy == 'month' ? text = Text('DEC', style: style) : text = Text('Week 4', style: style);
          break;
        default:
          text = Text('', style: style);
          break;
      }
    } else {
      switch (value.toInt()) {
        case 0:
          text = Text('Week 1', style: style);
          break;
        case 1:
          text = Text('Week 2', style: style);
          break;
        case 2:
          text = Text('Week 3', style: style);
          break;
        case 3:
          text = Text('Week 4', style: style);
          break;
        default:
          text = Text('', style: style);
          break;
      }
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: text,
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    final style = Theme.of(context)
        .textTheme
        .labelLarge!
        .copyWith(color: ColorPalate.subHeading, fontWeight: FontWeight.bold, fontSize: 10);
    String text;
    switch (value.toInt()) {
      case 1:
        widget.viewBy == 'month' ? text = '40 k' : text = '10k';
        break;
      case 3:
        widget.viewBy == 'month' ? text = '70 K' : text = '30 k';
        break;
      case 5:
        widget.viewBy == 'month' ? text = '1 L' : text = '50k';
        break;
      default:
        return Container();
    }

    return Text(text, style: style, textAlign: TextAlign.left);
  }

  LineChartData mainData() {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: const Color(0xffe7e8ec),
            strokeWidth: 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return FlLine(
            color: const Color(0xffe7e8ec),
            strokeWidth: 1,
          );
        },
      ),
      lineTouchData: LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: ColorPalate.primaryBG,
          tooltipRoundedRadius: 8,
          fitInsideHorizontally: true,
          fitInsideVertically: true,
        ),
        getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
          return spotIndexes.map((index) {
            return TouchedSpotIndicatorData(
              FlLine(
                color: ColorPalate.secondaryColor
                    .withOpacity(0.5), // Change this to your desired indicator color
                strokeWidth: 1,
              ),
              FlDotData(
                show: true,
                getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                  radius: 6,
                  color: ColorPalate.secondaryColor.withOpacity(0.5), // Indicator dot color
                  strokeWidth: 2,
                  strokeColor: Colors.white,
                ),
              ),
            );
          }).toList();
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 25,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: false,
        border: Border.all(color: const Color.fromARGB(255, 128, 140, 149)),
      ),
      minX: 0,
      maxX: widget.viewBy == 'month' ? 11 : 3,
      minY: 0,
      maxY: 6,
      lineBarsData: [
        LineChartBarData(
          spots: widget.dataSpots,
          isCurved: true,
          preventCurveOverShooting: true,
          barWidth: 3,
          color: ColorPalate.secondaryColor,
          isStrokeCapRound: true,
          dotData: const FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                ColorPalate.secondaryColor.withOpacity(0.8),
                ColorPalate.secondaryColor.withOpacity(0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
