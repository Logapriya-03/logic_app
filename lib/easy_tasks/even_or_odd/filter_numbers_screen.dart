import 'package:flutter/material.dart';

class FilterNumbersScreen extends StatefulWidget {
  const FilterNumbersScreen({super.key});

  @override
  State<FilterNumbersScreen> createState() => _FilterNumbersScreenState();
}

class _FilterNumbersScreenState extends State<FilterNumbersScreen> {
  Set<int> allNumbers = {
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
  };
  String? filters;
  Set<int> filteredOddNumbers = {};
  Set<int> filteredEvenNumbers = {};

  Set<int> getOddNumbers(int number) {
    if (number % 2 != 0) {
      filteredOddNumbers.add(number);
    }
    return filteredOddNumbers;
  }

  Set<int> getEvenNumbers(int number) {
    if (number % 2 == 0) {
      filteredEvenNumbers.add(number);
    }
    return filteredEvenNumbers;
  }

  void onButtonPressed(String filterName) {
    if (filterName == 'All') {
      setState(() {
        filters = filterName;
      });
    } else if (filterName == 'Odd') {
      allNumbers.map((number) {
        getOddNumbers(number);
      }).toList();
      setState(() {
        filters = filterName;
      });
    } else if (filterName == 'Even') {
      allNumbers.map((number) {
        getEvenNumbers(number);
      }).toList();
      setState(() {
        filters = filterName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Even or Odd Filter'),),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildFilterContainer(
                  filterText: 'All',
                  color: filters== 'All' ? Colors.orange : Colors.grey,
                  onTap: () {
                    onButtonPressed('All');
                  },
                ),
                SizedBox(width: 8.0),
                _buildFilterContainer(
                  filterText: 'Odd',
                  color: filters== 'Odd' ? Colors.orange : Colors.grey,
                  onTap: () {
                    onButtonPressed('Odd');
                  },
                ),
                SizedBox(width: 8.0),
                _buildFilterContainer(
                  filterText: 'Even',
                  color: filters== 'Even' ? Colors.orange : Colors.grey,
                  onTap: () {
                    onButtonPressed('Even');
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            _buildFilteredListView(filters),
          ],
        ),
      ),
    );
  }

  Widget _buildFilteredListView(String? filters) {
    switch (filters) {
      case 'Even':
        return _buildListView(
          numbers: filteredEvenNumbers,
          itemCount: filteredEvenNumbers.length,
          color: Colors.green,
        );
      case 'Odd':
        return _buildListView(
          numbers: filteredOddNumbers,
          itemCount: filteredOddNumbers.length,
          color: Colors.red,
        );
      case 'All':
        return _buildListView(
          numbers: allNumbers,
          itemCount: allNumbers.length,
        );
      default:
        return _buildListView(
          numbers: allNumbers,
          itemCount: allNumbers.length,
        );
    }
  }

  Widget _buildListView({
    int? itemCount,
    required Set<int> numbers,
    Color? color,
  }) {
    return Expanded(
      child: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5.0,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '${numbers.elementAt(index)}',
                style: TextStyle(color: color),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterContainer({
    required String filterText,
    void Function()? onTap,
    Color? color,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(side: BorderSide(color: color!)),
      child: Text(filterText, style: TextStyle(color: Colors.black)),
    );
  }
}
