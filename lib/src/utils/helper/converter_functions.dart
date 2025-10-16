String displayTextGetter<T>(T value) {
  if (value == null) {
    return '';
  }
  return value.toString().split('.').last;
}
