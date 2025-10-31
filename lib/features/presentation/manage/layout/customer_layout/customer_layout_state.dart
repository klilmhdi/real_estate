part of 'customer_layout_cubit.dart';

sealed class CustomerLayoutState extends Equatable {
  const CustomerLayoutState();

  @override
  List<Object> get props => [];
}

final class CustomerLayoutInitial extends CustomerLayoutState {}

class ChangeBottomNavigationBarState extends CustomerLayoutState {
  final int index;

  const ChangeBottomNavigationBarState(this.index);

  @override
  List<Object> get props => [index];
}
