import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';

class ZekerScreen extends StatelessWidget {
  const new({super.key, required this.zeker});

  final zekerModel zeker;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 300),
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Text(
          zeker.text,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 25,
            fontFamily: 'PlaywriteFRTrad',
            color: Color(0xff0D5823),
          ),
        ),
      ),
    );
  }
}
