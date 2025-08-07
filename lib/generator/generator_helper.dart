String convertStringToLowerSnakeCase(String input) {
  StringBuffer result = StringBuffer();

  for (int i = 0; i < input.length; i++) {
    String char = input[i];
    if (char.toUpperCase() == char && char.toLowerCase() != char) {
      // 대문자일 경우
      if (i != 0) {
        result.write('_'); // 앞에 언더스코어 추가
      }
      result.write(char.toLowerCase()); // 소문자로 변환
    } else {
      result.write(char);
    }
  }

  return result.toString();
}