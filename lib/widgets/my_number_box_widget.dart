import 'package:material_ui/material_ui.dart';

class MyNumberBoxWidget extends StatelessWidget {
  final int number;
  final VoidCallback onTap;
  final bool disabled;

  const MyNumberBoxWidget({
    super.key,
    required this.number,
    required this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: Container(
        width: 120,
        height: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          "$number",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
