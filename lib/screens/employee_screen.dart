import 'package:assignment_4/models/employee.dart';
import 'package:flutter/material.dart';

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  TextEditingController employeeIDController = TextEditingController();
  TextEditingController fnameController = TextEditingController();
  TextEditingController departmentController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String gender = 'Male';

  List<EmployeeModel> employeeList = [];

  void savedEmployee() {
    if (employeeIDController.text.isEmpty ||
        fnameController.text.isEmpty ||
        departmentController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all your credentials')),
      );

      return;
    }

    EmployeeModel employee = EmployeeModel(
      employeeID: employeeIDController.text,
      fname: fnameController.text,
      gender: gender,
      department: departmentController.text,
      username: usernameController.text,
      password: passwordController.text,
    );

    setState(() {
      employeeList.add(employee);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Employee Saved Successfully')),
    );

    employeeIDController.clear();
    fnameController.clear();
    departmentController.clear();
    usernameController.clear();
    passwordController.clear();

    setState(() {
      gender = 'Male';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        title: const Text(
          'Employee Screen',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3D5AFE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Employee ID',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: employeeIDController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF3D5AFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFF3D5AFE),
                    width: 2,
                  ),
                ),
                hintText: 'Enter Employee ID',
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Full Name',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: fnameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF3D5AFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFF3D5AFE),
                    width: 2,
                  ),
                ),
                hintText: 'Enter Full Name',
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Gender',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: gender,
                  activeColor: const Color(0xFF3D5AFE),
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                const Text('Male'),

                const SizedBox(width: 20),

                Radio<String>(
                  value: 'Female',
                  groupValue: gender,
                  activeColor: const Color(0xFF3D5AFE),
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                const Text('Female'),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              'Department',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: departmentController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF3D5AFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFF3D5AFE),
                    width: 2,
                  ),
                ),
                hintText: 'Enter Department',
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Username',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF3D5AFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFF3D5AFE),
                    width: 2,
                  ),
                ),
                hintText: 'Enter Username',
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Password',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1A237E),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF3D5AFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFF3D5AFE),
                    width: 2,
                  ),
                ),
                hintText: 'Enter Password',
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: ElevatedButton(
                onPressed: savedEmployee,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D5AFE),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 36,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Save Employee'),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Employee List',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),

            const SizedBox(height: 10),

            employeeList.isEmpty
                ? const Text(
                    'No employees added yet.',
                    style: TextStyle(color: Color(0xFF9E9E9E)),
                  )
                : Column(
                    children: employeeList.map((emp) {
                      return Card(
                        color: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(
                            color: Color(0xFFBBDEFB),
                            width: 1,
                          ),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFF3D5AFE),
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                            ),
                          ),

                          title: Text(
                            emp.fname,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A237E),
                            ),
                          ),

                          subtitle: Text(
                            '${emp.employeeID} - ${emp.department}',
                            style: const TextStyle(color: Color(0xFF757575)),
                          ),

                          trailing: Text(
                            emp.gender,
                            style: const TextStyle(
                              color: Color(0xFF3D5AFE),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}
