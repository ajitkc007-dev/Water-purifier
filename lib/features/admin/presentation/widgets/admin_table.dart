import 'package:flutter/material.dart';

/// Page title plus a card holding a horizontally scrollable data table.
class AdminTable extends StatelessWidget {
  const AdminTable({super.key, required this.title, required this.columns, required this.rows, this.header});

  final String title;
  final Widget? header;
  final List<String> columns;
  final List<List<Widget>> rows;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(title, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 12),
      ?header,
      Card(
        child: rows.isEmpty
            ? const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('Nothing to show')),
              )
            : LayoutBuilder(
                builder: (_, c) => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: c.maxWidth),
                    child: DataTable(
                      dataRowMaxHeight: 64,
                      columns: [for (final col in columns) DataColumn(label: Text(col))],
                      rows: [
                        for (final r in rows) DataRow(cells: [for (final cell in r) DataCell(cell)]),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    ],
  );
}
