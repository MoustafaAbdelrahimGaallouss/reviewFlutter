import 'package:material_ui/material_ui.dart';

class CounterButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: 150,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 251, 251, 251),
        borderRadius: BorderRadius.circular(64),
        border: Border.all(color: Color(0xff0D5823), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '0',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w900,
            fontFamily: 'PlaywriteFRTrad',
            color: Color(0xff0D5823),
          ),
        ),
      ),
    );
  }
}
