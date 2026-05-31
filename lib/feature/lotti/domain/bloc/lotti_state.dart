part of 'lotti_bloc.dart';

@immutable
sealed class LottiState {}

final class LottiInitial extends LottiState {}

final class LoadingLottiState extends LottiState {}

final class LoadedLottiState extends LottiState {
  LoadedLottiState(this.list);

  final List<Lottimodel> list;
}

final class ErrorCityState extends LottiState {}
