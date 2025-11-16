import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:twogeda/APIServices/business_directory_api_services.dart';
import 'package:twogeda/models/business_data/business_data.dart';

part 'business_state.dart';
// part 'business_cubit.freezed.dart';

class BusinessCubit extends Cubit<BusinessesState> {
  BusinessCubit() : super(BusinessesInitial());

  final BusinessDirectoryApiServices apiService =
      BusinessDirectoryApiServices();

  void fetchBusinesses(String authToken) {
    emit(BusinessLoading());
    apiService.getBusinesses(authToken).then((businesses) {
      emit(BusinessesLoaded(businesses: businesses));
    }).catchError(
      (err) {
        print(err);
        emit(BusinessesLoadingError());
      },
    );
  }
}
