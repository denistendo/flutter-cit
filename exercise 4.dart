int feesBalanceUgx({required int total, required int paid, int discount = 0}) {
  return total - paid - discount;
}

bool isCleared(int balance) => balance <= 0;

void main() {
  print(feesBalanceUgx(total: 500000, paid: 300000));
  print(feesBalanceUgx(total: 500000, paid: 500000));
  print(feesBalanceUgx(total: 500000, paid: 200000, discount: 50000));

  print(isCleared(0));
  print(isCleared(-10000));
  print(isCleared(50000));
}
