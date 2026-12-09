import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/address.dart';

enum AddressesStatus { initial, loading, loaded, failure, deleted }

class AddressesState extends Equatable {
  const AddressesState({
    this.status = AddressesStatus.initial,
    this.addresses = const [],
    this.error,
  });

  final AddressesStatus status;
  final List<Address> addresses;
  final GenericException? error;

  @override
  List<Object?> get props => [status, addresses, error];
}
