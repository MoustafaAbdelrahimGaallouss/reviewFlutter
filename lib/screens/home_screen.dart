import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/widgets/home_screen_body.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          ' اختر  الذكر',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontFamily: 'PlaywriteFRTrad',
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff0D5823),
      ),
      body: HomePageBody(),
    );
  }
}
