import 'package:bloc/bloc.dart';

import '../../domain/entities/user.dart';
import '../../domain/usecases/get_user.dart';

sealed class UserEvent {}

class LoadUser extends UserEvent {
  final String id;
  LoadUser(this.id);
}

sealed class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final User user;
  UserLoaded(this.user);
}

class UserError extends UserState {
  final String message;
  UserError(this.message);
}

// bloc 8+ uses on<Event> handlers instead of mapEventToState.
class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUser getUser;

  UserBloc(this.getUser) : super(UserInitial()) {
    on<LoadUser>(_onLoadUser);
  }

  Future<void> _onLoadUser(LoadUser event, Emitter<UserState> emit) async {
    emit(UserLoading());
    try {
      final user = await getUser.execute(event.id);
      emit(UserLoaded(user));
    } catch (_) {
      emit(UserError('Failed to load user'));
    }
  }
}
