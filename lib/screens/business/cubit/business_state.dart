part of 'business_cubit.dart';

@immutable
abstract class BusinessesState {}

class BusinessesInitial extends BusinessesState {}

class BusinessLoading extends BusinessesState {}

class BusinessesLoadingError extends BusinessesState {}

class BusinessesLoaded extends BusinessesState {
  final List<Business> businesses;

  BusinessesLoaded({required this.businesses});
}
