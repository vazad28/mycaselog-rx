sealed class AsyncStateForm<T> {
  const AsyncStateForm();

  bool get isFailure => this is AsyncStateFormFailure;
  bool get isInit => this is AsyncStateFormInit;
  bool get isInitialized => this is AsyncStateFormInitialized;
  bool get isSubmitting => this is AsyncStateFormSubmitting;
  bool get isSuccess => this is AsyncStateFormSuccess;
  bool get isValidationError => this is AsyncStateFormValidationError;
}

class AsyncStateFormFailure<T> extends AsyncStateForm<T> {
  const AsyncStateFormFailure(this.e);
  final Exception e;
}

class AsyncStateFormInit<T> extends AsyncStateForm<T> {
  const AsyncStateFormInit();
}

class AsyncStateFormInitialized<T> extends AsyncStateForm<T> {
  const AsyncStateFormInitialized();
}

class AsyncStateFormValidationError<T> extends AsyncStateForm<T> {
  const AsyncStateFormValidationError();
}

class AsyncStateFormSubmitting<T> extends AsyncStateForm<T> {
  const AsyncStateFormSubmitting([this.message]);
  final String? message;
}

class AsyncStateFormSuccess<T> extends AsyncStateForm<T> {
  const AsyncStateFormSuccess(this.data);
  final T data;
}
