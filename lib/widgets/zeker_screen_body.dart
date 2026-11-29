import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';
import 'package:projecrt1/cubit/zeker_cubit.dart';
import 'package:projecrt1/widgets/counter_button.dart';
import 'package:projecrt1/widgets/zeker_screen_card.dart';

class ZekerPageBody extends StatelessWidget {
  const new({super.key, required this.zeker});

  final zekerModel zeker;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // الضغط على مساحة الشاشة يزيد عداد الذكر.
      onTap: () {
        BlocProvider.of<ZekerCubit>(context).incrementZeker();
      },
      child: Container(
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ZekerScreen(zeker: zeker),

            const SizedBox(height: 20),
            CounterButton(),
          ],
        ),
      ),
    );
  }
}
