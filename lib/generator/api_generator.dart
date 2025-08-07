// lib/api_generator.dart
import 'dart:async';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/constant/value.dart';
import '../api/api_util.dart';

class ApiGenerator extends Generator {
  @override
  FutureOr<String> generate(LibraryReader library, BuildStep buildStep) {
    final apiMethodMapEntries = <String>[];
    final apiEndPointMapEntries = <String>[];

    for (var annotatedElement in library.annotatedWith(TypeChecker.fromRuntime(APIGenerate))) {
      final classElement = annotatedElement.element as ClassElement;
      final httpMethod = annotatedElement.annotation.read('method').revive().accessor;
      final endPoint = annotatedElement.annotation.read('endPoint').stringValue;
      final typeName = classElement.name;

      apiMethodMapEntries.add('  $typeName: $httpMethod,');
      apiEndPointMapEntries.add('  $typeName: "$endPoint",');
    }

    return '''
    // GENERATED CODE - DO NOT MODIFY BY HAND

    import 'package:ongi_network/enums.dart';
    import 'api_util.dart';
    import 'api_definitions.dart';

    Map<Type, HttpMethod> apiMethodMap = {
${apiMethodMapEntries.join('\n')}
    };

    Map<Type, String> apiEndPointMap = {
${apiEndPointMapEntries.join('\n')}
    };
    ''';
  }
}