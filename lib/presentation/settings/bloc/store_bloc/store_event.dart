part of 'store_bloc.dart';

@freezed
abstract class StoreEvent with _$StoreEvent {
  const factory StoreEvent.create(StoreModel store, File? imageFile) = _Create;
  const factory StoreEvent.update(StoreModel store, File? imageFile) = _Update;
  const factory StoreEvent.delete(StoreModel store) = _Delete;
  const factory StoreEvent.reset() = _Reset;
}
