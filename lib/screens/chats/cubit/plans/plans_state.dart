part of 'plans_cubit.dart';

enum PlansStateStatus {
  loading,
  loaded,
  error,
}

class PlansState {
  final List<Plan> plans;
  final PlansStateStatus status;

  PlansState({
    required this.plans,
    required this.status,
  });

  factory PlansState.initial() => PlansState(
        plans: [],
        status: PlansStateStatus.loaded,
      );
}
