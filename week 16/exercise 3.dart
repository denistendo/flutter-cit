void printOptionalDetails(String? email, int? phoneDigits) {
  print(email ?? 'No email provided');
  print(email?.length);
  print(phoneDigits ?? 'No phone digits provided');
}

void main() {
  String? email;
  int? phoneDigits;

  printOptionalDetails(email, phoneDigits);

  email = 'deniss@example.com';
  phoneDigits = 12345678;

  printOptionalDetails(email, phoneDigits);
}
