import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonStateCubit extends Cubit<bool> {
  ButtonStateCubit() : super(false); // false = disabled initially

  void enable() => emit(true);
  void disable() => emit(false);
 // void toggle() => emit(!state);
}
