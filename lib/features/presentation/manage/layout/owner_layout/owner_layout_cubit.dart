import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'owner_layout_state.dart';

class OwnerLayoutCubit extends Cubit<OwnerLayoutState> {
  OwnerLayoutCubit() : super(OwnerLayoutInitial());
}
