import 'package:bloc/bloc.dart';

import 'package:msorted/mAds/models/ad_model.dart';

final emptyAdCampaign = AdCampaign(
  id: '',
  title: '',
  description: '',
  thumbnail: '',
  impressions: 0,
  clicks: 0,
  link: '',
  category: '',
  days: 0,
  daysElapsed: 0,
  budget: 0,
  range: 0,
  isActive: false,
  location: '',
  createdAt: DateTime.now(),
);

class AdCubit extends Cubit<AdCampaign> {
  AdCubit() : super(emptyAdCampaign);

  void setAdCampaign(AdCampaign adCampaign) {
    emit(adCampaign);
  }

  void clearAdCampaign() {
    emit(emptyAdCampaign);
  }
}
