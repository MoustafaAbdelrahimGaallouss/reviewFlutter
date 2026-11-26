import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';
import 'package:projecrt1/widgets/zeker_screen_body.dart';

class DhekerScreen extends StatelessWidget {
  new({super.key, required this.zeker});

  zekerModel zeker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       
        title: Text(
          ' عداد الذكر',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontFamily: 'PlaywriteFRTrad',
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.replay_sharp, color: Colors.white),
          ),
        ],
        centerTitle: true,
        backgroundColor: Color(0xff0D5823),
      ),
      body: ZekerPageBody(zeker: zeker),
    );
  }
}
