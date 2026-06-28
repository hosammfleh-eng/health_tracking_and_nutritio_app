import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';

class OnBoardingModel {
  final String imagepath;
  final String subTitle;
  final String title;
  OnBoardingModel({
    required this.imagepath,
    required this.subTitle,
    required this.title,
  });
}

List<OnBoardingModel> onBoardingData = [
  OnBoardingModel(
    imagepath: Assets.imageOnBording,
    subTitle:
        "Kalorilerin ve besinlerin dökümünü görün, porsiyon ölçülerini karşılaştırın ve yediğiniz yiyeceklerin hedeflerinizi nasıl desteklediğini keşfedin.",
    title: "İyi sağlık yediklerinizle başlar",
  ),
  OnBoardingModel(
    imagepath: Assets.imageOnBording1,
    subTitle:
        "Kalorilerin ve besinlerin dökümünü görün, porsiyon ölçülerini karşılaştırın ve yediğiniz yiyeceklerin hedeflerinizi nasıl desteklediğini keşfedin.",
    title: "İyi sağlık yediklerinizle başlar",
  ),
];
