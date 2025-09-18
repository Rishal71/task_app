import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_app/common/widgets/textFormField.dart';
import 'package:task_app/feature/register/widget/addtreatment.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Text Controllers
  final nameCtrl = TextEditingController();
  final whatsappCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final totalCtrl = TextEditingController();
  final discountCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final balanceCtrl = TextEditingController();

  // Dropdowns
  String? location;
  String? branch;
  String? payment = "Cash";

  // Date & Time
  DateTime? treatmentDate;
  String? hour;
  String? minute;

  // Treatments list
  List<TreatmentWidget> treatments = [];

  @override
  void dispose() {
    nameCtrl.dispose();
    whatsappCtrl.dispose();
    addressCtrl.dispose();
    totalCtrl.dispose();
    discountCtrl.dispose();
    advanceCtrl.dispose();
    balanceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF27643E);
    const Color inputBg = Color(0xFFF2F2F2);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // 🔹 removed back arrow
        title: Text(
          "Register",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text Fields using CustomTextField
              CustomTextField(
                controller: nameCtrl,
                hintText: "Enter your full name",
                labelText: "Name",
              ),
              const SizedBox(height: 12),

              CustomTextField(
                controller: whatsappCtrl,
                hintText: "Enter your Whatsapp number",
                labelText: "Whatsapp Number",
              ),
              const SizedBox(height: 12),

              CustomTextField(
                controller: addressCtrl,
                hintText: "Enter your full address",
                labelText: "Address",
              ),
              const SizedBox(height: 12),

              // Dropdowns
              _buildDropdown(
                "Location",
                ["Kochi", "Bangalore", "Delhi"],
                location,
                (val) => setState(() => location = val),
                inputBg,
              ),
              _buildDropdown(
                "Branch",
                ["Main Branch", "Sub Branch"],
                branch,
                (val) => setState(() => branch = val),
                inputBg,
              ),

              const SizedBox(height: 12),
              Text(
                "Treatments",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),

              // Render added TreatmentWidgets
              Column(children: treatments),

              const SizedBox(height: 10),
             
              

              const SizedBox(height: 12),
              CustomTextField(
                controller: totalCtrl,
                hintText: "Enter total amount",
                labelText: "Total Amount",
              ),
              const SizedBox(height: 12),

              CustomTextField(
                controller: discountCtrl,
                hintText: "Enter discount",
                labelText: "Discount Amount",
              ),
              const SizedBox(height: 12),

              // Payment Options
              Text(
                "Payment Option",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  _buildRadio("Cash"),
                  _buildRadio("Card"),
                  _buildRadio("UPI"),
                ],
              ),

              const SizedBox(height: 10),
              CustomTextField(
                controller: advanceCtrl,
                hintText: "Enter advance",
                labelText: "Advance Amount",
              ),
              const SizedBox(height: 12),

              CustomTextField(
                controller: balanceCtrl,
                hintText: "Enter balance",
                labelText: "Balance Amount",
              ),
              const SizedBox(height: 12),

              // Date Picker
              Text(
                "Treatment Date",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => treatmentDate = picked);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: inputBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        treatmentDate == null
                            ? "Select Date"
                            : "${treatmentDate!.day}/${treatmentDate!.month}/${treatmentDate!.year}",
                        style: GoogleFonts.poppins(fontSize: 14),
                      ),
                      const Icon(Icons.calendar_month, color: Colors.green),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),
              // Time picker
              Text(
                "Treatment Time",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: inputBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text("Hour"),
                      items: List.generate(
                        12,
                        (i) => DropdownMenuItem(
                          value: "${i + 1}",
                          child: Text("${i + 1}"),
                        ),
                      ),
                      onChanged: (val) => setState(() => hour = val),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: inputBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text("Minutes"),
                      items: ["00", "15", "30", "45"]
                          .map(
                            (m) => DropdownMenuItem(value: m, child: Text(m)),
                          )
                          .toList(),
                      onChanged: (val) => setState(() => minute = val),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              // Save button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Handle save
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? value,
    void Function(String?) onChanged,
    Color inputBg,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              filled: true,
              fillColor: inputBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            hint: Text("Choose $label".toLowerCase()),
            value: value,
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildRadio(String value) {
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: payment,
          onChanged: (val) => setState(() => payment = val),
        ),
        Text(value),
      ],
    );
  }
}
