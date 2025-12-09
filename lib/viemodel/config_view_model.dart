import 'dart:io';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snaptocode/core/constants/enums.dart';

class ConfigState {
  final File? selectedImage;
  final Framework? framework;
  final StylingLibrary? styling;
  final IconSet? iconSet;

  ConfigState({
    this.selectedImage,
    this.framework = Framework.flutter,
    this.styling = StylingLibrary.materialUI,
    this.iconSet = IconSet.materialIcons,
  });

  ConfigState copyWith({
    File? selectedImage,
    bool clearImage = false,
    Framework? framework,
    StylingLibrary? styling,
    IconSet? iconSet,
  }) {
    return ConfigState(
      selectedImage: clearImage ? null : (selectedImage ?? this.selectedImage),
      framework: framework ?? this.framework,
      styling: styling ?? this.styling,
      iconSet: iconSet ?? this.iconSet,
    );
  }
}

class ConfigViewModel extends StateNotifier<ConfigState> {
  final ImagePicker _picker = ImagePicker();

  ConfigViewModel() : super(ConfigState());

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      state = state.copyWith(selectedImage: File(image.path));
    }
  }

  void clearImage() {
    state = state.copyWith(clearImage: true);
  }

  void setConfig({
    Framework? framework,
    StylingLibrary? styling,
    IconSet? iconSet,
  }) {
    state = state.copyWith(
      framework: framework,
      styling: styling,
      iconSet: iconSet,
    );
  }

  ConfigState getConfig() {
    return ConfigState(
      framework: state.framework ?? Framework.flutter,
      styling: state.styling ?? StylingLibrary.materialUI,
      iconSet: state.iconSet ?? IconSet.materialIcons,
    );
  }
}
