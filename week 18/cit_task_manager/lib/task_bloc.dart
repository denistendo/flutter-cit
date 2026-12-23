import 'package:flutter_bloc/flutter_bloc.dart';

class TaskBlocTask {
  const TaskBlocTask({required this.id, required this.title});

  final int id;
  final String title;
}

sealed class TaskEvent {}

final class TaskAdded extends TaskEvent {
  TaskAdded(this.title);

  final String title;
}

final class TaskRemoved extends TaskEvent {
  TaskRemoved(this.id);

  final int id;
}

class TaskBloc extends Bloc<TaskEvent, List<TaskBlocTask>> {
  TaskBloc() : super(const [TaskBlocTask(id: 1, title: 'Pay school fees')]) {
    on<TaskAdded>((event, emit) {
      emit([
        ...state,
        TaskBlocTask(
          id: state.isEmpty ? 1 : state.last.id + 1,
          title: event.title,
        ),
      ]);
    });

    on<TaskRemoved>((event, emit) {
      emit(state.where((task) => task.id != event.id).toList());
    });
  }
}
