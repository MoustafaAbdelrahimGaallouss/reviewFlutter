import 'package:flutter_bloc/flutter_bloc.dart';

part 'zeker_state.dart';

class ZekerCubit extends Cubit<ZekerState> {
  // يبدأ العداد من صفر عند إنشاء الـCubit.
  ZekerCubit() : super(const ZekerState(zekerCounter: 0));

  // زيادة قيمة العداد وإرسال حالة جديدة لتحديث الواجهة.
  void incrementZeker() {
    emit(ZekerState(zekerCounter: state.zekerCounter + 1));
  }

  // تصفير العداد وإرسال الحالة الجديدة للواجهة.
  void resetZeker() {
    emit(const ZekerState(zekerCounter: 0));
  }
}
