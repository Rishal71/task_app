import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TreatmentWidget extends StatefulWidget {
  const TreatmentWidget({super.key, this.onRemove});

  final VoidCallback? onRemove;

  @override
  State<TreatmentWidget> createState() => _TreatmentWidgetState();
}

class _TreatmentWidgetState extends State<TreatmentWidget> {
  String? selectedTreatment;
  int maleCount = 0;
  int femaleCount = 0;

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF27643E);
    const Color inputBg = Color(0xFFF2F2F2);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Choose Treatment",
                  style: GoogleFonts.poppins(
                      fontSize: 15, fontWeight: FontWeight.w600)),
              if (widget.onRemove != null)
                IconButton(
                    onPressed: widget.onRemove,
                    icon: const Icon(Icons.close, color: Colors.red)),
            ],
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintText: "Choose preferred treatment",
              filled: true,
              fillColor: inputBg,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
            value: selectedTreatment,
            items: ["Massage", "Couple Combo", "Spa"]
                .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                .toList(),
            onChanged: (val) => setState(() => selectedTreatment = val),
          ),
          const SizedBox(height: 16),
          _buildCounterRow("Male", maleCount, (val) {
            setState(() => maleCount = val);
          }, primaryGreen, inputBg),
          const SizedBox(height: 12),
          _buildCounterRow("Female", femaleCount, (val) {
            setState(() => femaleCount = val);
          }, primaryGreen, inputBg),
        ],
      ),
    );
  }

  Widget _buildCounterRow(
      String label, int value, Function(int) onChanged, Color primaryGreen, Color inputBg) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: inputBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(label,
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
        ),
        const Spacer(),
        IconButton(
          style: IconButton.styleFrom(
              backgroundColor: primaryGreen, foregroundColor: Colors.white),
          onPressed: () {
            if (value > 0) onChanged(value - 1);
          },
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 8),
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: Text("$value",
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(width: 8),
        IconButton(
          style: IconButton.styleFrom(
              backgroundColor: primaryGreen, foregroundColor: Colors.white),
          onPressed: () {
            onChanged(value + 1);
          },
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
