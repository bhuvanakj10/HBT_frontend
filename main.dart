import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

const String baseUrl = "http://127.0.0.1:8000"; 

void main() {
  runApp(const TimesheetApp());
}

class TimesheetApp extends StatelessWidget {
  const TimesheetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HBT Timesheet Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1B365D),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B365D),
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ============================================================================
// 1. LOGIN SCREEN
// ============================================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigationContainer()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B365D),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              padding: const EdgeInsets.all(32.0),
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.access_time_filled, size: 64, color: Color(0xFF1B365D)),
                    const SizedBox(height: 16),
                    const Text(
                      "Timesheet Portal",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1B365D)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Please log in to continue", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: 'Employee ID / Email',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter ID/Email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter password';
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1B365D),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: handleLogin,
                        child: const Text('LOGIN', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// 2. MAIN CONTAINER WITH TAB NAVIGATION & EXACT HEADER UI
// ============================================================================
class MainNavigationContainer extends StatefulWidget {
  const MainNavigationContainer({super.key});

  @override
  State<MainNavigationContainer> createState() => _MainNavigationContainerState();
}

class _MainNavigationContainerState extends State<MainNavigationContainer> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        selectedTabIndex = _tabController.index;
      });
    });
  }

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  void showMenuDialog(String title, String content) {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: const TextStyle(color: Color(0xFF1B365D), fontWeight: FontWeight.bold)),
        content: Text(content),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: const Color(0xFF1B365D),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Color(0xFF142744)),
                accountName: Text("Akilan Veerabatheren"),
                accountEmail: Text("Hi,"),
              ),
              ListTile(
                leading: const Icon(Icons.edit_calendar, color: Colors.white),
                title: const Text("Update Timesheet", style: TextStyle(color: Colors.white)),
                onTap: () {
                  _tabController.animateTo(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.table_chart, color: Colors.white),
                title: const Text("Timesheet Report", style: TextStyle(color: Colors.white)),
                onTap: () {
                  _tabController.animateTo(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.event, color: Colors.white),
                title: const Text("Global Holidays", style: TextStyle(color: Colors.white)),
                onTap: () => showMenuDialog("Global Holidays 2026", "• New Year's Day - Jan 1\n• Independence Day - Aug 15\n• Diwali - Nov 8"),
              ),
              ListTile(
                leading: const Icon(Icons.person_off, color: Colors.white),
                title: const Text("Employee Absences", style: TextStyle(color: Colors.white)),
                onTap: () => showMenuDialog("Employee Absences", "No pending absence requests found for this period."),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text("Logout", style: TextStyle(color: Colors.white)),
                onTap: logout,
              ),
            ],
          ),
        ),
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56.0),
        child: AppBar(
          backgroundColor: const Color(0xFF1B365D),
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                selectedTabIndex == 0 ? "Update Timesheet" : "Timesheet Report",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.help_outline, color: Colors.white70, size: 18),
            ],
          ),
          actions: [
            if (selectedTabIndex == 0) ...[
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Total hours", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  Text("Jun: 88, 15-21 Jun: 8", style: TextStyle(color: Colors.white70, fontSize: 11)),
                ],
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.assignment_return, color: Colors.white, size: 14),
                label: const Text("Go to Last Week", style: TextStyle(color: Colors.white, fontSize: 12)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.save, size: 14),
                label: const Text("Save", style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1B365D),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
              ),
              const SizedBox(width: 12),
            ],
            // H.B.T Logo placeholder
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(border: Border.all(color: Colors.white54), borderRadius: BorderRadius.circular(2)),
              child: const Text("H•B•T", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
            )
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF142744),
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.amber,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              tabs: const [
                Tab(icon: Icon(Icons.edit_calendar), text: "Update Timesheet"),
                Tab(icon: Icon(Icons.bar_chart), text: "Timesheet Report"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                UpdateTimesheetTab(),
                TimesheetReportTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TAB 1: UPDATE TIMESHEET SCREEN (MATCHING IMAGE 2)
// ============================================================================
class JobItem {
  final int id;
  final String code;
  final String description;

  JobItem({required this.id, required this.code, required this.description});

  factory JobItem.fromJson(Map<String, dynamic> json) {
    return JobItem(
      id: json['JobID'],
      code: json['JobCode'],
      description: json['JobDescription'],
    );
  }
}

class TimesheetRow {
  JobItem? selectedJob;
  List<TextEditingController> controllers;

  TimesheetRow({this.selectedJob, List<TextEditingController>? controllers})
      : controllers = controllers ?? List.generate(7, (_) => TextEditingController());
}

class UpdateTimesheetTab extends StatefulWidget {
  const UpdateTimesheetTab({super.key});

  @override
  State<UpdateTimesheetTab> createState() => _UpdateTimesheetTabState();
}

class _UpdateTimesheetTabState extends State<UpdateTimesheetTab> {
  List<JobItem> availableJobs = [
    JobItem(id: 1, code: '8888006', description: 'Aftermarket'),
    JobItem(id: 2, code: '9999991', description: 'Vacation/Sick'),
  ];
  DateTime currentWeekStart = DateTime(2026, 6, 15);
  List<TimesheetRow> rows = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    rows.add(TimesheetRow(selectedJob: availableJobs[0]));
    rows.add(TimesheetRow(selectedJob: availableJobs[1]));
    rows[0].controllers[0].text = "8"; // Set default Mon 8 hrs from image
  }

  @override
  Widget build(BuildContext context) {
    List<String> daysName = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFEBF3FF),
              border: Border.all(color: const Color(0xFFBCE0FD)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFF0052CC), size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "If you are not seeing your projects, please contact your Team Lead / Project Manager to add your name to the Job Code's Team Members list in the system. Please contact support if the issue persists even after that.",
                    style: TextStyle(fontSize: 12, color: Color(0xFF172B4D)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Table Layout
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 20,
              headingRowColor: WidgetStateProperty.all(const Color(0xFFF1F5F9)),
              columns: [
                const DataColumn(
                  label: Row(
                    children: [
                      Text('Job Description', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B365D))),
                      SizedBox(width: 4),
                      Icon(Icons.cleaning_services_outlined, size: 14, color: Colors.grey),
                    ],
                  ),
                ),
                const DataColumn(label: Text('Job Code', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B365D)))),
                ...List.generate(7, (index) {
                  DateTime date = currentWeekStart.add(Duration(days: index));
                  String formattedDate = "${date.day}/${date.month}/${date.year}";
                  String labelText = "$formattedDate\n${daysName[index]}";
                  if (index == 0) labelText = "$formattedDate\nMon - 8 hrs";

                  return DataColumn(
                    label: Text(
                      labelText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF1B365D)),
                    ),
                  );
                }),
              ],
              rows: rows.map((row) {
                return DataRow(
                  cells: [
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
                        child: DropdownButton<JobItem>(
                          value: row.selectedJob,
                          underline: const SizedBox(),
                          isExpanded: false,
                          items: availableJobs.map((JobItem job) {
                            return DropdownMenuItem<JobItem>(
                              value: job,
                              child: Text(job.description, style: const TextStyle(fontSize: 13, color: Color(0xFF1B365D))),
                            );
                          }).toList(),
                          onChanged: (JobItem? newValue) {
                            setState(() {
                              row.selectedJob = newValue;
                            });
                          },
                        ),
                      ),
                    ),
                    DataCell(Text(row.selectedJob?.code ?? '', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B365D)))),
                    ...List.generate(7, (dayIndex) {
                      return DataCell(
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 60,
                              height: 32,
                              child: TextField(
                                controller: row.controllers[dayIndex],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 13),
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.zero,
                                  fillColor: Colors.white,
                                  filled: true,
                                ),
                              ),
                            ),
                            if (dayIndex == 0 && row.selectedJob?.code == '8888006') ...[
                              const SizedBox(width: 4),
                              const Icon(Icons.chat_bubble_outline, size: 16, color: Colors.grey),
                            ]
                          ],
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TAB 2: TIMESHEET REPORT SCREEN (MATCHING IMAGE 1)
// ============================================================================
class TimesheetReportTab extends StatelessWidget {
  const TimesheetReportTab({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> daysName = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Navigation Header (< Jun > 2026 :: 88 hours)
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.chevron_left, color: Color(0xFF1B365D)),
              Text(" Jun ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B365D))),
              Icon(Icons.chevron_right, color: Color(0xFF1B365D)),
              SizedBox(width: 16),
              Text("2026  ::  88 hours", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B365D))),
            ],
          ),
          const SizedBox(height: 24),
          // Main Table Report
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Days Header Row
                Row(
                  children: [
                    const SizedBox(width: 160),
                    ...List.generate(26, (index) {
                      int dayNum = index + 1;
                      String dayText = daysName[index % 7];
                      bool isWorked = (dayNum <= 5 || (dayNum >= 8 && dayNum <= 12) || dayNum == 15);
                      return Container(
                        width: 32,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        child: Column(
                          children: [
                            Text("$dayNum", style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            Text(dayText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF1B365D))),
                            Text(isWorked ? "8" : "", style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 8),
                Container(height: 2, width: 1050, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                // Row 1: Aftermarket
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text("Aftermarket", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo.shade900, fontSize: 13)),
                    ),
                    const SizedBox(width: 10),
                    const Text("80", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(width: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      color: const Color(0xFFF0F7FF),
                      child: Row(
                        children: List.generate(26, (index) {
                          int dayNum = index + 1;
                          bool isWorked = (dayNum <= 5 || (dayNum >= 8 && dayNum <= 12) || dayNum == 15);
                          return Container(
                            width: 32,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(
                              isWorked ? "8" : "",
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF0052CC), fontWeight: FontWeight.w500),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Row 2: Vacation/Sick
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text("Vacation/Sick", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo.shade900, fontSize: 13)),
                    ),
                    const SizedBox(width: 10),
                    const Text("8", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(width: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      color: const Color(0xFFF0F7FF),
                      child: Row(
                        children: List.generate(26, (index) {
                          int dayNum = index + 1;
                          bool isSick = (dayNum == 3);
                          return Container(
                            width: 32,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(
                              isSick ? "8" : "",
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF0052CC), fontWeight: FontWeight.w500),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}