import 'package:material_ui/material_ui.dart';
import 'package:ZekerApp/widgets/home_screen_body.dart';

class HomePage extends StatelessWidget {
  @override
  const HomePage({super.key});

  @override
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
        elevation: 8,
      ),
      // الـCubit مشترك من مستوى التطبيق، لذلك لا نحتاج Provider هنا.
      body: HomePageBody(),
    );
  }
}
