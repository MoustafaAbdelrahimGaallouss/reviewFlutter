import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';
import 'package:projecrt1/cubit/zeker_cubit.dart';
import 'package:projecrt1/helper.dart';
import 'package:projecrt1/screens/dheker_screen.dart';
import 'package:projecrt1/widgets/dhikere_card.dart';

class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ZekerCubit, ZekerState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              opacity: 0.2,
              image: AssetImage('assets/Images/882.jpg'),
              fit: BoxFit.cover,
            ),
          ),

          child: Column(
            children: [
              Container(
                height: 64,
                decoration: BoxDecoration(
                  color: kMainColor,
                  border: Border.merge(
                    Border(
                      bottom: BorderSide(
                        color: Colors.white, //.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                    Border(
                      bottom: BorderSide(
                        color: Colors.white, //.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: azkaerList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        // يبدأ الذكر المختار بعداده من الصفر.
                        BlocProvider.of<ZekerCubit>(context).resetZeker();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DhekerScreen(zeker: azkaerList[index]),
                          ),
                        );
                      },
                      child: DhekerCard(zeker: azkaerList[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
