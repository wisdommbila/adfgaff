part of 'contact_cubit.dart';

enum ContactsStatus {
  loading,
  failed,
  success,
}

class ContactsState {
  final List<Contact> contacts;
  final ContactsStatus status;
  ContactsState({
    required this.contacts,
    required this.status,
  });

  factory ContactsState.initial() =>
      ContactsState(contacts: [], status: ContactsStatus.success);
}
