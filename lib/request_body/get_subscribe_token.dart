import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'body'),
    Field('String', 'title'),
    Field('int', 'userId'),
  ],
)
class GetSubscribeToken {}
