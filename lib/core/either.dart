sealed class Either<L, R> {
  const Either();

  T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn);
}

class Left<L, R> extends Either<L, R> {
  final L value;
  const Left({required this.value});

  @override
  T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn) {
    return leftFn(value);
  }
}

class Right<L, R> extends Either<L, R> {
  final R value;

  Right({required this.value});
  
  @override
  fold<T>(Function(L l) leftFn, Function(R r) rightFn) {
   return rightFn(value);
  }

  
}
