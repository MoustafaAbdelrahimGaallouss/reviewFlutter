import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/Models/dheker_model.dart';
import 'package:projecrt1/cubit/zeker_cubit.dart';

class ZekerScreen extends StatelessWidget {
  const new({super.key, required this.zeker});

  final zekerModel zeker;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // الضغط على بطاقة الذكر يصفر العداد.
      onTap: () => BlocProvider.of<ZekerCubit>(context).incrementZeker(),
      child: Container(
        // width: MediaQuery.of(context).size.width * 0.92,
        // height: MediaQuery.of(context).size.height * 0.3,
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
          child: Center(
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
        ),
      ),
    );
  }
}
