part of 'detail_bloc.dart';

abstract class DetailEvent extends BaseEvent {
  const DetailEvent();
}

class LoadProduct extends DetailEvent {
  final int id;

  const LoadProduct(this.id);
}
