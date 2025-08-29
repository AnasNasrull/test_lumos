void main() {
  bool _isValid(String s) {
    var kurungBuka = '(';
    var kurungTutup = ')';
    var kurungSikuBuka = '[';
    var kurungSikuTutup = ']';
    var kurungKurawalBuka = '{';
    var kurungKurawalTutup = '}';

    if (s.length.isOdd) {
      return false;
    } else if (s.isEmpty) {
      return true;
    } else {
      var list = s.split('');
      bool result = false;

      for (int i = 0; i < list.length - 1; i++) {
        if ((list[i] == kurungBuka && list[i + 1] == kurungTutup) ||
            (list[i] == kurungSikuBuka && list[i + 1] == kurungSikuTutup) ||
            (list[i] == kurungKurawalBuka &&
                list[i + 1] == kurungKurawalTutup)) {
          result = true;
        } else {
          int tempIndex = list.length - 1;
          for (int i = 0; i < list.length / 2; i++) {
            if ((list[i] == kurungBuka && list[tempIndex] == kurungTutup) ||
                (list[i] == kurungSikuBuka &&
                    list[tempIndex] == kurungSikuTutup) ||
                (list[i] == kurungKurawalBuka &&
                    list[tempIndex] == kurungKurawalTutup)) {
              result = true;
            } else {
              result = false;
            }

            tempIndex--;
          }
        }
      }

      return result;
    }
  }

  print("true : ${_isValid("")}");
  print("true : ${_isValid("()[]{}")}");
  print("true : ${_isValid("()[]{}()[]{}")}");
  print("false : ${_isValid("()[]{}()[]{}}")}");
  print("true : ${_isValid("([{}])")}");
  print("false : ${_isValid("([{{}")}");
  print("false : ${_isValid("([})")}");
}
