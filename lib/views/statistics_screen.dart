import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_first_app/viewmodels/hiring_view_model.dart';
import 'package:provider/provider.dart';

class StatisticsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Statistics', style: GoogleFonts.lato()),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Consumer<HiringViewModel>(
        builder: (context, viewModel, child) {
          return ListView(
            padding: EdgeInsets.all(16),
            children: [
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: viewModel.jobs.length.toDouble() + 5,
                    barGroups: viewModel.jobs
                        .asMap()
                        .entries
                        .map(
                          (entry) => BarChartGroupData(
                            x: entry.key,
                            barRods: [
                              BarChartRodData(
                                toY: viewModel.candidates
                                    .where((c) =>
                                        c.appliedPosition == entry.value.title)
                                    .length
                                    .toDouble(),
                                color: Colors.lightBlue,
                              )
                            ],
                          ),
                        )
                        .toList(),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              viewModel.jobs[value.toInt()].title,
                              style: GoogleFonts.lato(fontSize: 10),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
