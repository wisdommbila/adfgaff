import 'package:google_mobile_ads/google_mobile_ads.dart';

class InterstitialAdManager {
  InterstitialAd? _interstitialAd;
  bool _isAdLoaded = false;

  // TODO: Replace with your actual ad unit ID
  final String _adUnitId = 'ca-app-pub-9398703909928104/5281041050'; // Test ad unit ID

  Future<void> loadAd() async {
    await InterstitialAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isAdLoaded = true;
          _interstitialAd!.fullScreenContentCallback =
              FullScreenContentCallback(
                onAdDismissedFullScreenContent: (InterstitialAd ad) {
                  _isAdLoaded = false;
                  _interstitialAd?.dispose(); // Dispose of the ad here
                  _interstitialAd = null;
                  loadAd(); // Load a new ad after dismissal
                },
                onAdFailedToShowFullScreenContent:
                    (InterstitialAd ad, AdError error) {
                  _isAdLoaded = false;
                  _interstitialAd?.dispose(); // Dispose of the ad here
                  _interstitialAd = null;
                  loadAd(); // Load a new ad after failure
                },
              );
        },
        onAdFailedToLoad: (LoadAdError error) {
          _isAdLoaded = false;
          _interstitialAd = null;
          print('Interstitial ad failed to load: $error');
        },
      ),
    );
  }

  void showAd() {
    if (_isAdLoaded && _interstitialAd != null) {
      _interstitialAd!.show();
    } else {
      print('Interstitial ad is not ready yet.');
    }
  }
}
