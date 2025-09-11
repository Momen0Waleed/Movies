part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class ChangeScreenState extends HomeState{
  final int index;
  ChangeScreenState(this.index);
}

class RecentMovieState extends HomeState{
  final int index;
  RecentMovieState(this.index);
}
