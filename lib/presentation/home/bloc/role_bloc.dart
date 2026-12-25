import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_event.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_state.dart';

class RoleBloc extends Bloc<RoleEvent, RoleState> {
  RoleBloc() : super(const RoleState()) {
    on<RoleSwitched>((event, emit) {
      emit(state.copyWith(activeRole: event.role));
    });
  }
}
