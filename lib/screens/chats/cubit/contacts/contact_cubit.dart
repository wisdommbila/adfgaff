import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:twogeda/screens/chats/api_services/contacts_api_services.dart';
import 'package:twogeda/screens/chats/models/contact.dart';

part 'contact_state.dart';

class ContactCubit extends Cubit<ContactsState> {
  ContactCubit() : super(ContactsState.initial());
  final contactApiServices = ContactsApiServices();

  void loadContacts(String authToken) {
    emit(ContactsState(contacts: [], status: ContactsStatus.loading));
    contactApiServices.loadContacts(authToken).then((res) {
      emit(ContactsState(contacts: res, status: ContactsStatus.success));
    }).catchError((err) {
      if (kDebugMode) print(err);
      emit(ContactsState(
          contacts: state.contacts, status: ContactsStatus.failed));
    });
  }
}
