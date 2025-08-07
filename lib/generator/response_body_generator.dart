import 'dart:async';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/constant/value.dart';
import 'generator_helper.dart';
import '../api/api_util.dart';

class ResponseBodyGenerator extends GeneratorForAnnotation<ResponseBodyGenerate> {
  @override
  FutureOr<String> generateForAnnotatedElement(
      Element element, ConstantReader annotation, BuildStep buildStep) {
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError(
        'Generator cannot target ${element.runtimeType}.',
        element: element,
      );
    }

    final classElement = element as ClassElement;
    final className = classElement.name;
    final fields = <String, String>{};
    final isObject = annotation.read('isObject').boolValue;

    final fieldList = annotation.read('fields').listValue;
    for (var field in fieldList) {
      final fieldType = field.getField('fieldType')?.toStringValue();
      final fieldName = field.getField('fieldName')?.toStringValue();
      if (fieldType != null && fieldName != null) {
        fields[fieldName] = fieldType;
      }
    }

    final buffer = StringBuffer();

    if (!isObject) {
      buffer.writeln('// GENERATED CODE - DO NOT MODIFY BY HAND');
      buffer.writeln("import 'package:ongi_network/network.dart';");
      buffer.writeln("import 'package:json_annotation/json_annotation.dart';");
      buffer.writeln("import 'package:ongi/response_object/export/export.gen.dart';");
      buffer.writeln("import 'package:ongi/response_object/export/export.dart';");
      buffer.writeln();
      buffer.writeln('part \'${convertStringToLowerSnakeCase(className)}.g.dart\';');
    }

    buffer.writeln();
    buffer.writeln('@JsonSerializable()');
    buffer.write('class $className');
    if (!isObject) {
      buffer.writeln(' extends ResponseBody {');
    }
    else {
      buffer.writeln(' {');
    }
    buffer.writeln('  ////////////////////////////////////////////////////////////////////////////');
    fields.forEach((name, type) {
      buffer.writeln('  final $type $name;');
    });
    buffer.writeln('  ////////////////////////////////////////////////////////////////////////////');
    buffer.writeln();
    buffer.writeln('  $className({');
    if (!isObject) {
      buffer.writeln('    required super.code,');
    }
    fields.forEach((name, type) {
      buffer.writeln('    required this.$name,');
    });
    buffer.writeln('  });');
    buffer.writeln('  factory $className.fromJson(Map<String, dynamic> json) => _\$${className}FromJson(json);');
    buffer.writeln('  @override');
    buffer.writeln('  Map<String, dynamic> toJson() => _\$${className}ToJson(this);');
    buffer.writeln('}');

    return buffer.toString();
  }



}