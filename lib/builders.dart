import 'package:build/build.dart';
import 'package:ongi/Generator/request_body_generator.dart';
import 'package:source_gen/source_gen.dart';
import 'Generator/api_generator.dart';
import 'Generator/response_body_generator.dart';
import 'generator/design_data_object_generator.dart';
import 'generator/response_object_generator.dart';
import 'package:glob/glob.dart';

Builder apiBuilder(BuilderOptions options) =>
    LibraryBuilder(ApiGenerator(), generatedExtension: '.gen.dart');

Builder requestBodyBuilder(BuilderOptions options) {
  return RequestBodyBuilder();
}

Builder responseBodyBuilder(BuilderOptions options) {
  return ResponseBodyBuilder();
}

Builder responseObjectBuilder(BuilderOptions options) {
  return ResponseObjectBuilder();
}

Builder responseObjectExportBuilder(BuilderOptions options) =>
    ResponseObjectExportBuilder();

Builder designDataObjectBuilder(BuilderOptions options) {
  return DesignDataObjectBuilder();
}

abstract class RequestAndResponseBodyBuilder implements Builder {
  @override
  Future build(BuildStep buildStep) async {

    final lib = await buildStep.resolver
        .libraryFor(buildStep.inputId, allowSyntaxErrors: false);

    final generator = createGenerator();
    var createdUnit = await generator.generate(LibraryReader(lib), buildStep);
    createdUnit = createdUnit.trim();
    final inputId = buildStep.inputId;
    final outputId = AssetId(
        inputId.package,
        inputId.path
            .replaceFirst(pathReplaceBegin(), pathReplaceEnd())
    );
    
    await buildStep.writeAsString(outputId, createdUnit);
  }
  
  String pathReplaceBegin();
  String pathReplaceEnd();
  GeneratorForAnnotation createGenerator();
  
  @override
  Map<String, List<String>> get buildExtensions => {
    '${pathReplaceBegin()}{{}}.dart': ['${pathReplaceEnd()}{{}}.dart'],
  };
}

class RequestBodyBuilder extends RequestAndResponseBodyBuilder {
  @override
  String pathReplaceBegin() => 'lib/request_body/';

  @override
  String pathReplaceEnd() => 'lib/request_body/generated/';

  @override
  GeneratorForAnnotation createGenerator() => RequestBodyGenerator();
}

class ResponseBodyBuilder extends RequestAndResponseBodyBuilder {
  @override
  String pathReplaceBegin() => 'lib/response_body/';

  @override
  String pathReplaceEnd() => 'lib/response_body/generated/';

  @override
  GeneratorForAnnotation createGenerator() => ResponseBodyGenerator();
}

class ResponseObjectBuilder extends RequestAndResponseBodyBuilder {
  @override
  String pathReplaceBegin() => 'lib/response_object/';

  @override
  String pathReplaceEnd() => 'lib/response_object/generated/';

  @override
  GeneratorForAnnotation createGenerator() => ResponseObjectGenerator();
}

class DesignDataObjectBuilder extends RequestAndResponseBodyBuilder {
  @override
  String pathReplaceBegin() => 'lib/design_data_object/';

  @override
  String pathReplaceEnd() => 'lib/design_data_object/generated/';

  @override
  GeneratorForAnnotation createGenerator() => DesignDataObjectGenerator();
}

class ResponseObjectExportBuilder implements Builder {
  @override
  final buildExtensions = const {
    '.dart': ['.gen.dart']
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final assetId = buildStep.inputId;
    final contentBuffer = StringBuffer();

    // lib/response_object 디렉토리의 모든 파일 검색
    final glob = Glob('lib/response_object/*.dart');
    final files = await buildStep.findAssets(glob).toList();

    for (var file in files) {
      if (file.path != assetId.path) {
        final filename = file.uri.pathSegments.last;
        contentBuffer.writeln("export '../generated/$filename';");
      }
    }

    // export.dart 파일 생성
    final outputId = assetId.changeExtension('.gen.dart');
    await buildStep.writeAsString(outputId, contentBuffer.toString());
  }
}