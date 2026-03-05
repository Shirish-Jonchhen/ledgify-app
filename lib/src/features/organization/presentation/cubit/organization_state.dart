class OrganizationState {
  final String name;
  OrganizationState({required this.name});
}

class OrganizationInitial extends OrganizationState {
  OrganizationInitial() : super(name: 'Organization');
}
