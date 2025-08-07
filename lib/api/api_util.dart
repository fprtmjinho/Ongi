import 'package:ongi_network/enums.dart';

class APIGenerate {
  final HttpMethod method;
  final String endPoint;
  const APIGenerate(this.method, this.endPoint);
}

class RequestBodyGenerate {
  final List<Field> fields;
  final bool isObject;
  const RequestBodyGenerate({required this.fields, this.isObject = false});
}

class ResponseBodyGenerate {
  final List<Field> fields;
  final bool isObject;
  const ResponseBodyGenerate({required this.fields, this.isObject = false});
}

class ResponseObjectGenerate {
  final List<Field> fields;
  const ResponseObjectGenerate({required this.fields});
}

class DesignDataObjectGenerate {
  final List<Field> fields;
  const DesignDataObjectGenerate({required this.fields});
}

class Field {
  final String fieldType;
  final String fieldName;
  const Field(this.fieldType, this.fieldName);
}