import 'package:flutter/material.dart';

class Datum {
  int? id;
  String? employeeName;
  int? employeeSalary;
  int? employeeAge;

  Datum({this.id, this.employeeName, this.employeeSalary, this.employeeAge});
}

class EmployeePage extends StatefulWidget {
  EmployeePage({super.key});

  @override 
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  final List<Datum> employees = [
    Datum(
      id: 1,
      employeeName: 'Tiger Nixon',
      employeeSalary: 320800,
      employeeAge: 61,
    ),
    Datum(
      id: 2,
      employeeName: 'Garrett Winters',
      employeeSalary: 170750,
      employeeAge: 63,
    ),
    Datum(
      id: 3,
      employeeName: 'Ashton Cox',
      employeeSalary: 86000,
      employeeAge: 66,
    ),
    Datum(
      id: 4,
      employeeName: 'Cedric Kelly',
      employeeSalary: 433060,
      employeeAge: 22,
    ),
    Datum(
      id: 5,
      employeeName: 'Airi Satou',
      employeeSalary: 162700,
      employeeAge: 33,
    ),
    Datum(
      id: 6,
      employeeName: 'Brielle Williamson',
      employeeSalary: 372000,
      employeeAge: 61,
    ),
    Datum(
      id: 7,
      employeeName: 'Herrod Chandler',
      employeeSalary: 137500,
      employeeAge: 59,
    ),
    Datum(
      id: 8,
      employeeName: 'Rhona Davidson',
      employeeSalary: 327900,
      employeeAge: 55,
    ),
    Datum(
      id: 9,
      employeeName: 'Colleen Hurst',
      employeeSalary: 205500,
      employeeAge: 39,
    ),
    Datum(
      id: 10,
      employeeName: 'Sonya Frost',
      employeeSalary: 103600,
      employeeAge: 23,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3EBF6),
      appBar: AppBar(
        title: Text('Employee App'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final employee = employees[index];
          return Card(
            color: Colors.white,
            elevation: 0,
            margin: EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Text(
                    '${index + 1}',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employee.employeeName ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${employee.employeeAge}',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${employee.employeeSalary}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
