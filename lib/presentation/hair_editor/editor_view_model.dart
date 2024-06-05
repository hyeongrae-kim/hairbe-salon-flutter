import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/dto/editor/editor_single_image_request_dto.dart';
import 'package:hbsalon/data/repository/editor_repository_impl.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_provider.dart';
import 'package:hbsalon/presentation/hair_editor/editor_state.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:uuid/uuid.dart';

final editorViewModelProvider = AsyncNotifierProvider<EditorViewModelNotifier, EditorState>(EditorViewModelNotifier.new);

class EditorViewModelNotifier extends AsyncNotifier<EditorState> {
  @override
  FutureOr<EditorState> build() async {
    return await fetchData();
  }

  Future<EditorState> fetchData() async {
    final editorRepository = ref.read(editorRepositoryProvider);
    final gender = ref.read(genderStateProvider);

    final thumbnailPathDtoList = await editorRepository.getHairEditorThumbnails(language: 'KO', gender: gender);
    final List<String> thumbnailPathList = thumbnailPathDtoList.map((e) => e.thumbnailPath).toList();
    final String imgName = const Uuid().v4();

    return EditorState(
      thumbnailPathList: thumbnailPathList,
      imgPathList: List.generate(thumbnailPathList.length, (index) => ''),
      imgName: imgName,
      selectedIdx: 0,
      initState: true,
    );
  }

  Future<void> selectStyle(int index) async {
    final EditorState beforeState = state.requireValue;
    final editorRepository = ref.read(editorRepositoryProvider);
    final gender = ref.read(genderStateProvider);

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (index == 0) {
      } else if (beforeState.imgPathList[index].isNotEmpty) {
        return beforeState.copyWith(selectedIdx: index);
      } else {
        if (beforeState.initState) {
          Uint8List? data = ref.read(editorModelProvider);
          if (data == null) throw (Exception("error"));
          String url = await editorRepository.getImgUploadUrl(beforeState.imgName, gender.en);
          await editorRepository.uploadImgToServer(url, File.fromRawPath(data));
        }

        // EditorSingleImageRequestDto editorSingleImageRequestDto = EditorSingleImageRequestDto(
        //   imgName: imgName,
        //   userName: userName,
        //   token: token,
        //   thumbnailName: thumbnailName,
        // );
        // editorRepository.requestHairGeneration(editorSingleImageRequestDto);
      }
      return beforeState.copyWith(selectedIdx: index);
    });
  }
}
