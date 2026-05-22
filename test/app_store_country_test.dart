import 'dart:io';

import 'package:app_store_country/app_store_country.dart';
import 'package:app_store_country/app_store_country_method_channel.dart';
import 'package:app_store_country/app_store_country_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAppStoreCountryPlatform
    with MockPlatformInterfaceMixin
    implements AppStoreCountryPlatform {
  @override
  Future<String?> getCountryCode() => Future.value('USA');
}

void main() {
  final AppStoreCountryPlatform initialPlatform =
      AppStoreCountryPlatform.instance;

  test('$MethodChannelAppStoreCountry is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAppStoreCountry>());
  });

  test('platform interface returns mocked country code', () async {
    AppStoreCountryPlatform.instance = MockAppStoreCountryPlatform();
    expect(
      await AppStoreCountryPlatform.instance.getCountryCode(),
      'USA',
    );
  });

  test('getCountryCode returns null on non-iOS hosts', () async {
    AppStoreCountryPlatform.instance = MockAppStoreCountryPlatform();
    final result = await AppStoreCountry.getCountryCode();
    if (Platform.isIOS) {
      expect(result, 'USA');
    } else {
      expect(result, isNull);
    }
  });

  test('isUnitedStates mirrors getCountryCode', () async {
    AppStoreCountryPlatform.instance = MockAppStoreCountryPlatform();
    final isUS = await AppStoreCountry.isUnitedStates();
    expect(isUS, Platform.isIOS);
  });

  test('isExternalPaymentSupported respects configured set', () {
    AppStoreCountry.setExternalPaymentSupportedCountries({'USA', 'gbr'});
    expect(AppStoreCountry.isExternalPaymentSupported('USA'), isTrue);
    expect(AppStoreCountry.isExternalPaymentSupported('gbr'), isTrue);
    expect(AppStoreCountry.isExternalPaymentSupported('DEU'), isFalse);
  });
}
