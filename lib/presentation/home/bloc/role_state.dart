import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/core/enums/user_role.dart';

class RoleState extends Equatable {
  final UserRole activeRole;

  const RoleState({this.activeRole = UserRole.passenger});

  RoleState copyWith({UserRole? activeRole}) {
    return RoleState(activeRole: activeRole ?? this.activeRole);
  }

  @override
  List<Object?> get props => [activeRole];
}
