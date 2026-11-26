import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'zeker_state.dart';

class ZekerCubit extends Cubit<ZekerState> {
  ZekerCubit() : super(ZekerInitial());
}
