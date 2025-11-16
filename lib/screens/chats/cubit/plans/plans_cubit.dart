import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/chats/api_services/plan_api_services.dart';
import 'package:twogeda/screens/chats/models/plan.dart';

part 'plans_state.dart';

class PlansCubit extends Cubit<PlansState> {
  PlansCubit() : super(PlansState.initial());
  final plansApiServices = ChatSubscriptionPlansApiServices();

  void loadPlans(String authToken) {
    emit(PlansState(plans: state.plans, status: PlansStateStatus.loading));
    plansApiServices.getPlans(authToken).then((r) {
      emit(PlansState(plans: r, status: PlansStateStatus.loaded));
    }).catchError((err) {
      emit(PlansState(plans: state.plans, status: PlansStateStatus.error));
    });
  }
}
