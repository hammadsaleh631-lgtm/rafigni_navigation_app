import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/core/enums/user_role.dart';

abstract class RoleEvent extends Equatable {
  const RoleEvent();
  @override
  List<Object?> get props => [];
}

class RoleSwitched extends RoleEvent {
  final UserRole role;
  const RoleSwitched(this.role);
  @override
  List<Object?> get props => [role];
}
