import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';
import 'package:projecrt1/screens/dheker_screen.dart';
import 'package:projecrt1/widgets/dhikere_card.dart';

class HomePageBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          opacity: 0.2,
          image: AssetImage('assets/Images/882.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: ListView.builder(
        itemCount: azkaerList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (context) => DhekerScreen(zeker: azkaerList[index]),
                ),
              );
            },
            child: DhekerCard(zeker: azkaerList[index]),
          );
        },
      ),
    );
  }
}
