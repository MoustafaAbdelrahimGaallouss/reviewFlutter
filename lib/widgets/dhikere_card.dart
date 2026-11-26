import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';

class DhekerCard extends StatelessWidget {
  DhekerCard({super.key, required this.zeker});
  zekerModel zeker;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        height: 100,
        width: double.infinity,
        child: Center(
          child: Text(
            zeker.text,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 25,
              fontFamily: 'PlaywriteFRTrad',
              color: Color(0xff0D5823),
            ),
          ),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }
}
