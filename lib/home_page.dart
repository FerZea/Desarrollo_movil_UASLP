import 'package:flutter/material.dart';
import 'grid_cell.dart';
import 'color_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const rows = 6;
  static const cols = 4;

  late List<List<Color>> grid;

  @override
  void initState() {
    super.initState();
    grid = List.generate(
      rows,
          (_) => List.generate(cols, (_) => Colors.blue),
    );


    grid[2][0] = Colors.cyan;
    grid[2][1] = Colors.red;
    grid[2][2] = Colors.orange;
    grid[2][3] = Colors.green;

  }


  int _rowOfIndex(int idx) => idx ~/ cols;
  int _colOfIndex(int idx) => idx % cols;

  void _onTapCell(int idx) {
    final r = _rowOfIndex(idx);
    final c = _colOfIndex(idx);

    setState(() {
      if (r == 0) {
        grid[r][c] = (grid[r][c] == Colors.blue) ? Colors.black : Colors.blue;
      }

      // Fila 1: no hace nada

      else if (r == 2)
      {
      if (c == 0 || c == 3) {
        final tmp0 = grid[r][0];
        grid[r][0] = grid[r][3];
        grid[r][3] = tmp0;
      }
      else if (c == 1 || c == 2) {
        final tmp1 = grid[r][1];
        grid[r][1] = grid[r][2];
        grid[r][2] = tmp1;
      }
    }


      // Fila 3: no hace nada

      else if (r == 4 && c == 0) {
        for (int j = 1; j < cols; j++) {
          grid[r][j] = randomColor();
        }
      }

      // Fila 5: no hace nada
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cuadrícula 4×6')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: rows * cols,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
          ),
          itemBuilder: (context, index) {
            final r = _rowOfIndex(index);
            final c = _colOfIndex(index);
            return GridCell(
              color: grid[r][c],
              onTap: _tapEnabled(r, c) ? () => _onTapCell(index) : null,
            );
          },
        ),
      ),
    );
  }

  bool _tapEnabled(int r, int c) {
    if (r == 0) return true;           // alterna
    if (r == 2) return true;           // intercambios
    if (r == 4 && c == 0) return true; // aleatorio al tocar col 0
    return false;                      // demás no hacen nada
  }
}
