import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../../profile/domain/usecases/get_me_usecase.dart';
import '../../domain/usecases/delete_address_usecase.dart';
import 'addresses_state.dart';

class AddressesCubit extends Cubit<AddressesState> {
  AddressesCubit(this._getMe, this._deleteAddress) : super(const AddressesState());

  final GetMeUseCase _getMe;
  final DeleteAddressUseCase _deleteAddress;

  Future<void> load() async {
    emit(const AddressesState(status: AddressesStatus.loading));

    final profileResult = await _getMe(const NoParams());

    profileResult.fold(
      (exception) => emit(AddressesState(status: AddressesStatus.failure, error: exception)),
      (profile) => emit(
        AddressesState(status: AddressesStatus.loaded, addresses: profile.addresses),
      ),
    );
  }

  Future<void> deleteAddress(String addressId) async {
    final result = await _deleteAddress(addressId);

    result.fold(
      (exception) => emit(
        AddressesState(
          status: AddressesStatus.failure,
          addresses: state.addresses,
          error: exception,
        ),
      ),
      (_) => emit(
        AddressesState(
          status: AddressesStatus.deleted,
          addresses: state.addresses.where((a) => a.id != addressId).toList(),
        ),
      ),
    );
  }
}
