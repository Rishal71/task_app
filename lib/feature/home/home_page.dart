import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:task_app/controller/patient_controller.dart';
import 'package:task_app/feature/register/view/register_page.dart';
import 'package:task_app/model/patient_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedSort = "Date";

  @override
  void initState() {
    super.initState();
    // Fetch patients when the page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PatientsProvider>().getPatientProvider();
    });
  }
  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF27643E);
    const Color inputBg = Color(0xFFF2F2F2);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search bar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: inputBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search for treatments",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Search",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Sort by section
              Row(
                children: [
                  Text(
                    "Sort by : ",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: selectedSort,
                    underline: const SizedBox(),
                    borderRadius: BorderRadius.circular(12),
                    items: const [
                      DropdownMenuItem(value: "Date", child: Text("Date")),
                      DropdownMenuItem(value: "Name", child: Text("Name")),
                    ],
                    onChanged: (val) {
                      setState(() {
                        selectedSort = val!;
                        // TODO: implement sort logic if needed
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Patient/Booking list
              Expanded(
                child: Consumer<PatientsProvider>(
                  builder: (context, provider, child) {
                    if (provider.isload) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (provider.patient.isEmpty) {
                      return const Center(child: Text("No Patients Available"));
                    }
                    return ListView.builder(
                      itemCount: provider.patient.length,
                      itemBuilder: (context, index) {
                        final PatientModel patient = provider.patient[index];
                        return _buildBookingCard(patient, index, primaryGreen);
                      },
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                  },
                  child: const Text(
                    "Register Now",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookingCard(
    PatientModel patient,
    int index,
    Color primaryGreen,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            "${index + 1}. ${patient.name}",
            style: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            patient.patientdetailsSet != null &&
                    patient.patientdetailsSet!.isNotEmpty
                ? patient.patientdetailsSet!
                      .map((e) => e.treatmentName ?? "")
                      .where((name) => name.isNotEmpty)
                      .join(", ")
                : "Treatment not available",
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.green,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          // Date + Staff row
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                size: 18,
                color: Colors.redAccent,
              ),
              const SizedBox(width: 6),
              Text(
                patient.dateNdTime ?? "N/A",
                style: GoogleFonts.poppins(fontSize: 14),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.group, size: 18, color: Colors.deepOrange),
              const SizedBox(width: 6),
              // Text(
              //   patient.staff ?? "N/A",
              //   style: GoogleFonts.poppins(fontSize: 14),
              // ),
            ],
          ),
          const SizedBox(height: 14),

          // Register button
        ],
      ),
    );
  }
}
