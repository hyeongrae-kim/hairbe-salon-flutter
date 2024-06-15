import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/dto/view/style_image_dto.dart';
import 'package:hbsalon/data/dto/view/style_image_list_dto.dart';
import 'package:hbsalon/data/repository/salon_repository_impl.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/model/style_photo_model.dart';
import 'package:hbsalon/initialize/salon_record_provider.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_screen.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_state.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';

final styleSelectViewModelProvider = AsyncNotifierProvider<StyleSelectViewModelNotifier, StyleSelectState>(StyleSelectViewModelNotifier.new);

class StyleSelectViewModelNotifier extends AsyncNotifier<StyleSelectState> {
  @override
  FutureOr<StyleSelectState> build() async {
    return await fetchData();
    // 임시 변수들
    // List<List<StylePhotoModel>> photoList = [];
    // List<String> styleNameList = ['레이어드 컷', '사이드 뱅', '슬릭컷', '히피펌', '리프컷', '원렝스 컷'];
    // for (int i = 0; i < 6; i++) {
    //   List<StylePhotoModel> tmpList = [];
    //   for (String url in imageUrls) {
    //     tmpList.add(StylePhotoModel(styleName: styleNameList[i], imgUrl: url, id: i));
    //   }
    //   photoList.add(tmpList);
    // }
    //
    // return StyleSelectState(
    //   photoList: photoList,
    //   selectedList: [],
    // );
  }

  void selectStyle(int rowIdx, int colIdx) async {
    if (!state.hasValue) return;

    final st = state.requireValue;
    if (!st.selectedList.contains(Point(rowIdx, colIdx)) && st.selectedList.length == 3) return;
    List<Point> selectedList = [];
    Point selected = Point(rowIdx, colIdx);
    selectedList.add(selected);

    for (var point in st.selectedList) {
      if (point.x == rowIdx && point.y == colIdx) {
        selectedList.removeAt(0);
      } else {
        selectedList.add(point);
      }
    }

    state = AsyncValue.data(state.requireValue.copyWith(selectedList: selectedList));

    // if (!state.selectedList.contains(Point(rowIdx, colIdx)) && state.selectedList.length == 3) return;
    //
    // List<Point> selectedList = [];
    // Point selected = Point(rowIdx, colIdx);
    // selectedList.add(selected);
    //
    // for (var point in state.selectedList) {
    //   if (point.x == rowIdx && point.y == colIdx) {
    //     selectedList.removeAt(0);
    //   } else {
    //     selectedList.add(point);
    //   }
    // }
    //
    // state = state.copyWith(selectedList: selectedList);
  }

  Future<StyleSelectState> fetchData() async {
    final viewRepository = ref.read(viewRepositoryProvider);
    final Gender gender = ref.read(genderStateProvider);
    final int index = ref.read(salonIdIndexStateProvider);
    final List<int> salonIdList = ref.read(salonRecordProvider).requireValue;
    final StyleImageListDto styleImageListDto = await viewRepository.getMagazineHotView(salonIdList[index], gender.en);
    final List<StyleImageDto> data = styleImageListDto.styleImageLists;
    ref.read(assetPhotosProvider.notifier).update((state) => []);

    List<List<StylePhotoModel>> photoList = [];
    List<String> inspectCategory = [];
    for (int i = 0; i < data.length; i++) {
      final style = data[i].hairStyleFilterDto;
      String styleName = '';
      String category = '';
      final fields = {
        'cut': style.cut,
        'perm': style.perm,
        'styling': style.styling,
        'length': style.length,
        'bangs': style.bangs,
        'color': style.color
      };
      fields.forEach((key, value) {
        if (value != null) {
          styleName = value;
          category = key;
        }
      });
      if (styleName.isEmpty) continue;
      if (styleName == '히피펌') {
        inspectCategory.add(styleName);
      } else {
        inspectCategory.add(category);
      }

      List<StylePhotoModel> tmpList = [];
      final imgDataList = data[i].hairStyleImageDtoList;
      for (int k = 0; k < imgDataList.length; k++) {
        tmpList.add(StylePhotoModel(id: imgDataList[k].id, styleName: styleName, imgUrl: imgDataList[k].url));
      }
      if (imgDataList.length < 5) {
        if (styleName == '히피펌') {
          for (var e in hippieTmpImageUrls) {
            tmpList.add(StylePhotoModel(id: 0, styleName: styleName, imgUrl: e));
          }
        } else if (category == 'perm') {
          for (var e in basicPermTmpImageUrls) {
            tmpList.add(StylePhotoModel(id: 0, styleName: styleName, imgUrl: e));
          }
        } else if (category == 'cut') {
          for (var e in cutTmpImageUrls) {
            tmpList.add(StylePhotoModel(id: 0, styleName: styleName, imgUrl: e));
          }
        } else {
          for (var e in lengthTmpImageUrls) {
            tmpList.add(StylePhotoModel(id: 0, styleName: styleName, imgUrl: e));
          }
        }
      }
      if (category == 'cut') {
        tmpList.insert(0, StylePhotoModel(id: 0, styleName: styleName, imgUrl: 'asset/images/editor/to_select_cut.webp'));
      } else if (category == 'perm' && styleName == '히피펌') {
        tmpList.insert(2, StylePhotoModel(id: 0, styleName: styleName, imgUrl: 'asset/images/editor/to_select_perm.webp'));
      } else if (category == 'length') {
        tmpList.insert(1, StylePhotoModel(id: 0, styleName: styleName, imgUrl: 'asset/images/editor/to_select_length.webp'));
      }
      photoList.add(tmpList);
    }
    if (inspectCategory.length != 4) {
      if (!inspectCategory.contains('히피펌')) {
        List<StylePhotoModel> tmpList = [];
        for (var e in hippieTmpImageUrls) {
          tmpList.add(StylePhotoModel(id: 0, styleName: '히피펌', imgUrl: e));
        }
        tmpList.insert(2, StylePhotoModel(id: 0, styleName: '히피펌', imgUrl: 'asset/images/editor/to_select_perm.webp'));
        photoList.add(tmpList);
      }
      if (!inspectCategory.contains('cut')) {
        List<StylePhotoModel> tmpList = [];
        for (var e in cutTmpImageUrls) {
          tmpList.add(StylePhotoModel(id: 0, styleName: '레이어드컷', imgUrl: e));
        }
        tmpList.insert(0, StylePhotoModel(id: 0, styleName: '레이어드컷', imgUrl: 'asset/images/editor/to_select_cut.webp'));
        photoList.add(tmpList);
      }
      if (!inspectCategory.contains('length')) {
        List<StylePhotoModel> tmpList = [];
        for (var e in lengthTmpImageUrls) {
          tmpList.add(StylePhotoModel(id: 0, styleName: '단발', imgUrl: e));
        }
        tmpList.insert(1, StylePhotoModel(id: 0, styleName: '단발', imgUrl: 'asset/images/editor/to_select_length.webp'));
        photoList.add(tmpList);
      }
      if (!inspectCategory.contains('perm')) {
        List<StylePhotoModel> tmpList = [];
        for (var e in basicPermTmpImageUrls) {
          tmpList.add(StylePhotoModel(id: 0, styleName: '물결펌', imgUrl: e));
        }
        photoList.add(tmpList);
      }
    }

    photoList.sort((a, b) {
      if (a.isEmpty || b.isEmpty) return 0; // Handle empty sublists if necessary
      return _compareStyleNames(a[0].styleName, b[0].styleName);
    });

    return StyleSelectState(
      photoList: photoList,
      selectedList: [],
    );
  }

  int _compareStyleNames(String a, String b) {
    const order = ['단발', '레이어드컷', '히피펌', '물결펌'];
    int indexA = order.indexOf(a);
    int indexB = order.indexOf(b);
    if (indexA == -1) indexA = order.length; // Not found, send to the end
    if (indexB == -1) indexB = order.length; // Not found, send to the end
    return indexA.compareTo(indexB);
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }
}

// 단발 임시 이미지
List<String> lengthTmpImageUrls = [
  'https://mud-kage.kakao.com/dn/laZ3t/btsiSSibi9Z/zFaOR2eBSXXXsKYsKPIMG1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bgO4WX/btsiQHnHrfd/k8OSXOkSuUFo2mLQsQG3fk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/9ZA1f/btsiu1tJ1Jp/9soBkJwVEd8gUSMktrQlz0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/dxlsNH/btsfaLaMZI3/p9vZIXVgtTs4SmE2Lq2JsK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/BXWmE/btsey4OZRD2/3DKW2DNljU3z7srn0DE560/img_750.jpg'
];

// 레이어드 컷 임시 이미지
List<String> cutTmpImageUrls = [
  'https://mud-kage.kakao.com/dn/d1dxAZ/btsiOhKAiso/JUuIuIMhgbkR60SfNkBuBK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/xLu6y/btsi3v81O38/VP6fKVHiTBBKt8MBrNm011/img_750.jpg',
  'https://mud-kage.kakao.com/dn/sIbfY/btsjcq7gQua/h7eHGhpfIlwUtafIe2Xg81/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bG6OHE/btsijM48lX8/VnuxvM0ANfZotGKrKM6Rk1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Je6j2/btsbChw2Cjd/R9gsA5FBK6GBOrJrfhLQ1k/img_750.jpg'
];

// 히피펌 임시 이미지
List<String> hippieTmpImageUrls = [
  'https://mud-kage.kakao.com/dn/dWxDOs/btsiJylNEng/MHTgPvpA9HTtQ2xd24Eikk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/4HE9K/btsh4PfKQZU/xri6AmAJ2hkRsAfy1VYeq0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cV6wtN/btsirJHywjX/7IW0hw4FFaLK4jTRsDr8i1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cRo7s3/btsic6DlaMv/yf4Vcno8N83nxBHy5HK5l0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bxbCFG/btr9N0KAsBw/UsvTRewgobku5MtK4FmQx1/img_750.jpg'
];

// 젤리펌&물결펌 임시 이미지
List<String> basicPermTmpImageUrls = [
  'https://mud-kage.kakao.com/dn/dQNCDw/btsa9KZOroS/rTsW4HWP0ra58DkQhTbkXK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bTmQ7n/btr8OVW2cfZ/iTKYkr85x2b5Kkx4LHq1KK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/7z6as/btrOyiyhO8C/bkf3KKV2hSdkbfkgezfEwK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bjdxh0/btrEvJdTKqA/Ylt3ZfkhYMHhyHwkTvi4Tk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bkOfqU/btrZzoodf2y/p5KhaSFI0CDhcWQqHDZ6OK/img_750.jpg'
];

List<String> imageUrls = [
  'https://mud-kage.kakao.com/dn/d1dxAZ/btsiOhKAiso/JUuIuIMhgbkR60SfNkBuBK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b51fiA/btsjeYWAYxo/QvKwQnQvFYeJ3TkIHP9TS0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/c4r1nD/btsjeZ2h0e5/kEv2eTZBK2hAvRCngkwKp1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/chCIb2/btsjbJMEl3a/rpKfhRutv9BiNktQ2K3BSk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/IRSWR/btsjcuoaFVd/hvwIlWFhfl6nVkOjo3C37k/img_750.jpg',
  'https://mud-kage.kakao.com/dn/qHpxA/btsjdkZSA32/2kyxiEob536NRI0wsFevuK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/f3ExL/btsjcuuUFqe/w9KB00WTvZ1UoSJowS0GYK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/CyVmw/btsja6VCBRi/PCd48ryY4pDEmj8iAihZF0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b12XX9/btsi0ZQQ3iD/sAqCWiOXCWJBmt9PpJlZ21/img_750.jpg',
  'https://mud-kage.kakao.com/dn/exvpfe/btsi2daf6t9/UhU3vRSguSKQrHbKkYklSk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/k45gL/btsi112eDSY/3wdYhCqs9S1Dp8XegW3SKK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bpHF7B/btsi3WZz0Jo/nDCryGble8s9MKo2kNR8Y1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/xLu6y/btsi3v81O38/VP6fKVHiTBBKt8MBrNm011/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bqRpPH/btsi2f6W9qX/4PhcKwsJ4agldbYk3PAQP1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/fHtI6/btsi5A9yZCG/sLxSqklTTXXOBUJoEYzEwK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/97byD/btsi41GkHFh/XpOCikoza6Ik2GKI17ZpSk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cs3vsH/btsi61lyCCE/N6NRefZwqOnIJ6FNZHC8Y1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/S4tU3/btsi2QMmpU0/aumQaiaLu4eyCNGK1E9wu0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/RHgO8/btsi5scBZCP/OwWxKqSxbWVGuPybNqUIUK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/O3Dsd/btsiNvoOwys/pukzQlesfzBR58h4zFLerK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/megLV/btsiNvbizh8/eykJUIYjbPKrQjXHOAi4JK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/oaWMW/btsiQIN6Z4I/tOojD1DScJBowBjCRQF601/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bKc1q9/btsiQ5CmOSB/kLBHJ72KytiX151mOoC2U0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/1mMWF/btsiOjBB0Zz/FzXDmPW0gGUSsyFUVke2LK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b22b2m/btsiRExSVx1/kk3HpI93kPAqs7TeKwhMN0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/sIbfY/btsjcq7gQua/h7eHGhpfIlwUtafIe2Xg81/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Y3Ox2/btsjdmXQqbK/KWQXiXyEH9Ns1zTokXmY50/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bYl7X1/btsiNarD5rU/jdLjDW1NGjmV7BY8DY2ikK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/ynlUd/btsiuCgBvFx/fkTbE2ablrm0tuzHEazkW1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/brqmoV/btsiwk7CSsE/OKWFLzv3BD07mz3I8hq7oK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bscTZX/btsis7WgO4j/TanKfUsFoPJPrdkgmkKs30/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cJJ5Vz/btsitzZg3wf/nAEAGWmcc8CV5B4tvBH2NK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bHtz4C/btsiuLdxrBq/feq2OICCXb9kRcZEg5RP70/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bzTEZ9/btsis0bwaGX/3C076crlJRsPr5yt1D9YnK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/CIPPg/btsiBKq7OIj/Di6apDfHY8848IPfWwIbi0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bUjP6z/btsivRxyOR8/zuTWiOrvKDRy2iTjrbgYzK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/ci0NAG/btsizcOWYEw/bwQivS2DOA1O4ElyACQjXk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/swwBt/btsis03Iem1/6JyKkDS6zlX8ImgG2g0rvk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b71kGy/btsiBLKjZOE/0fuNQP9zYICeRWcJsxgLF1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/tlBtx/btsjaKSSdT9/52nk0yTMsmpDL8sizHKCWk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/sElPg/btsje0NEU8I/zs7wH8nvKBT2ka3ChP25g0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/huC00/btsjaKygDhJ/e8GuWf149nqaN7TE7O2suk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/S6pkg/btsi9XkJ5rs/LzPbx0MIrJqCkdKLQ09v80/img_750.jpg',
  'https://mud-kage.kakao.com/dn/oxNxs/btsjaKrqIfs/2jG6Gh00dSAsSs9bnckx60/img_750.jpg',
  'https://mud-kage.kakao.com/dn/hlXcb/btsjaAifoFc/KnnxxVuro3gTmDp8GGdgIk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Z0SEJ/btsi6R59MK1/sSK84vTmUM8rEEl7hyVvRk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bFGfzk/btsjbJeqvTD/wri1TxkxxSnQsJubkcRSHk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/wRzDg/btsjavanmD8/OuodTkfkcdSkl2yerOz2Jk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/xGX7H/btsi609GhIs/kCRtw962ScitTds8OkgLM0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/ccepQb/btsjaUUTzHf/k77sKtfb3oKYFfHK5kINlk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b1ldFm/btsja6OkJJZ/IDpFOESdOZ2pRwPZmdI1L0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/uJzI1/btsjaB77L3g/1Zv19Ct87U9OJg6c1yCTf0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/slrlW/btsivSphxjs/VXipftm4vMYvSaKkU1w0p1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/crrovF/btsis0hNceZ/fVgndYG6DpiDceRmEpOw1k/img_750.jpg',
  'https://mud-kage.kakao.com/dn/coUDSJ/btsiutqcLdJ/LCglHehKP9L1ymmdQCSBrK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/xSB1f/btsivhpfvCb/hbTO21uFL7fJf3p9LyNf2K/img_750.jpg',
  'https://mud-kage.kakao.com/dn/csGqA0/btsivO1upcs/Ww8bZ9Mylc3t8lfVCBAVzk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/JAKkp/btsisSq2Iie/J4zXnw5rM9ZDs8KiklRcg0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/FCsXF/btsisRTbcSA/CPv8F3JrH6fmOTexLQW4h1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bRJ7f2/btsinZWstMO/RwOyFy1TzwoObD4ynvgGck/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bmb6xc/btsi2RLfewS/IfywbE1FlvyZocKZopmk11/img_750.jpg',
  'https://mud-kage.kakao.com/dn/c4nm0a/btsi5sDJWrs/feXwLy3p6XDkbYB2q5sBfK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/L07yy/btsi2FRQE5r/6BmrVkunB5oa5PL9sLFdYk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/dMWkBL/btsi3pHNycJ/CYxkK50cVFr7GYvD9z9CCk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bCPPrv/btsi3Yb2I5E/p5V2Brt4OymUvmmfPnC2d1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bqPqvB/btsi2N2w5pL/YEk8iKGYgE9CHKH5qchG9K/img_750.jpg',
  'https://mud-kage.kakao.com/dn/fGr4C/btsiSQsMnZ0/r3pKvYRhkG6liGt0OnF6S0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/xele7/btsi2yLkKYd/RPvxq5RVPJ2znFs46O60bk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/2pHGy/btsi11G2fjb/pdkdhZHWCGLp4AKpzz4ki1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/wguxK/btsi2GPQBZI/qSekBOdEKWXPUiBqSl4ub0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/pIJEX/btsiOetwS4f/nLWMUyYba77H7iXfU0EiA1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/otolU/btsiU5PlzIm/w9YoqLyhU9T5sFhdQE0qDk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/yypXo/btsiM9MSmNt/Cosv5HTcKdUK6oKvlrs781/img_750.jpg',
  'https://mud-kage.kakao.com/dn/b4RjEO/btsikVtD60s/xrOW4lfLq6Xar7UPzXKmhK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bruXuB/btsiljIab4P/uSZzKv2uGJVA4kQ1WUhkDk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bG6OHE/btsijM48lX8/VnuxvM0ANfZotGKrKM6Rk1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/wvgYp/btsioo2UVw1/o7cMrlYqjE1ZiwpyTCEksK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/IC7eq/btsijPt1DYV/NdAzKqrR9bqFMeJk2nYykk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bb9ZUx/btsigD8Kd0B/8ZFK7OHllJnFI0Pxc5mkak/img_750.jpg',
  'https://mud-kage.kakao.com/dn/w5Q4i/btsidWU2JxJ/OkvsjwMo0fbCuKgeq8KyC1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bmfrpc/btsil0hgb4y/sV9JGV6MP7NVOZz6kgGxGk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cSJ9xl/btsijW0YBJm/fnoo8XJ1kL7b822BgsmWI1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/ywozc/btsijLyEY8v/6XNzoCwNzkBM6mzXokqvD1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/nhV44/btsilJNgv2H/iHQMO3onK8iGvcvQ0VeVN0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bKfbz8/btsijQfl01w/8eJtLsCtO1slNat84udIaK/img_750.jpg',
  'https://mud-kage.kakao.com/dn/c512q6/btrJhyrU2Fc/nHGptubaA99fK0ReYapNK0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/daaHZg/btsilivHQ4Q/ekrnLRHNqyvjKMDXZKG1a1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/SD4g1/btsiOfzfChd/j6AkzZDrTNhplCCM5qUbk1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Je6j2/btsbChw2Cjd/R9gsA5FBK6GBOrJrfhLQ1k/img_750.jpg',
  'https://mud-kage.kakao.com/dn/iogPc/btr9V9O2Qd3/Or9bjLJgNfXVTTPRSBnXW1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Yn8Vs/btr9V9znXBK/pfHVLtfkhdqb5Jj45UGL4K/img_750.jpg',
  'https://mud-kage.kakao.com/dn/buj5M2/btr9OxH4WrL/tMpDk0r7FOTUBqS2Ch2UJ1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bfSSBC/btr9Gh7G1U4/zlFfYOLW4BVnGqGISPk770/img_750.jpg',
  'https://mud-kage.kakao.com/dn/beWMyr/btr0DULtQnH/s4FOA4fRqlfSM5hYgeaAKk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/cDxZtP/btrZNv0SIIB/E0fQLmkNjbzj3iOUDcX07k/img_750.jpg',
  'https://mud-kage.kakao.com/dn/RAzNg/btsh4k7Ym5X/G9qcElkRwJl3KYNznn1yT0/img_750.jpg',
  'https://mud-kage.kakao.com/dn/SHdMJ/btsh02VcPm6/QbyDqUkqCgkpQC3SXLPVuk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/tOXzF/btshpZdHOy1/gZrf2coBSSlIrJTBLgTmv1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/Bpuqj/btsg9OWScSv/oTYoyPv3BK036LsEZ5FiH1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/qTb4c/btsgECCtQXf/3oeK5bfVP5KjhgwUEbGrpk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/bDvL7F/btseBcSSFKY/KfV930WjcSB4Jb65VkkXAk/img_750.jpg',
  'https://mud-kage.kakao.com/dn/nWxpA/btsey7rddMl/3Qc5TWMXcD1IqsLzNEkZq1/img_750.jpg',
  'https://mud-kage.kakao.com/dn/ur7rW/btscPSXM8hC/K8AovQ3y2WHE15qof0Rbl1/img_750.jpg',
];
