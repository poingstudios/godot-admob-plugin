// MIT License
//
// Copyright (c) 2023-present Poing Studios
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

#import "PoingGodotAdMob.h"

PoingGodotAdMob *PoingGodotAdMob::instance = NULL;

PoingGodotAdMob::PoingGodotAdMob() {
    ERR_FAIL_COND(instance != NULL);
    
    instance = this;
}

PoingGodotAdMob::~PoingGodotAdMob() {
    if (instance == this) {
        instance = NULL;
    }
}

PoingGodotAdMob *PoingGodotAdMob::get_singleton() {
    return instance;
};

void PoingGodotAdMob::initialize() {
    [[GADMobileAds sharedInstance] startWithCompletionHandler:^(GADInitializationStatus *_Nonnull status)
    {
        Dictionary dictionary = [ObjectToGodotDictionary convertGADInitializationStatusToDictionary:status];
        emit_signal("on_initialization_complete", dictionary);
    }];
}
void PoingGodotAdMob::set_request_configuration(Dictionary requestConfigurationDictionary, PackedStringArray testDeviceIds) {
    String maxAdContentRating = requestConfigurationDictionary["max_ad_content_rating"];
    int ageRestrictedTreatment = requestConfigurationDictionary.has("age_restricted_treatment") ? (int)requestConfigurationDictionary["age_restricted_treatment"] : 0;
    int tagForChildDirectedTreatment = requestConfigurationDictionary.has("tag_for_child_directed_treatment") ? (int)requestConfigurationDictionary["tag_for_child_directed_treatment"] : -1;
    int tagForUnderAgeOfConsent = requestConfigurationDictionary.has("tag_for_under_age_of_consent") ? (int)requestConfigurationDictionary["tag_for_under_age_of_consent"] : -1;
    
    GADRequestConfiguration *requestConfiguration = [GADMobileAds sharedInstance].requestConfiguration;

    if (!maxAdContentRating.is_empty())
        requestConfiguration.maxAdContentRating = [NSString stringWithUTF8String:maxAdContentRating.utf8().get_data()];

    if (ageRestrictedTreatment > 0) {
        GADAgeRestrictedTreatment treatment = GADAgeRestrictedTreatmentUnspecified;
        if (ageRestrictedTreatment == 1) {
            treatment = GADAgeRestrictedTreatmentChild;
        } else if (ageRestrictedTreatment == 2) {
            treatment = GADAgeRestrictedTreatmentTeen;
        }
        requestConfiguration.ageRestrictedTreatment = treatment;
    } else if (tagForChildDirectedTreatment >= 0 || tagForUnderAgeOfConsent >= 0) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
        if (tagForChildDirectedTreatment >= 0)
            requestConfiguration.tagForChildDirectedTreatment = [NSNumber numberWithInt:tagForChildDirectedTreatment];
        
        if (tagForUnderAgeOfConsent >= 0)
            requestConfiguration.tagForUnderAgeOfConsent = [NSNumber numberWithInt:tagForUnderAgeOfConsent];
#pragma clang diagnostic pop
    } else {
        requestConfiguration.ageRestrictedTreatment = GADAgeRestrictedTreatmentUnspecified;
    }
        
    NSMutableArray<NSString *> *testDeviceIdsArray = [NSMutableArray arrayWithCapacity:testDeviceIds.size() + 1];
    for (String deviceId : testDeviceIds) {
        [testDeviceIdsArray addObject:[NSString stringWithUTF8String:deviceId.utf8().get_data()]];
    }
    
    requestConfiguration.testDeviceIdentifiers = testDeviceIdsArray;
    NSLog(@"AdMob requestConfiguration: maxAdContentRating=%@, ageRestrictedTreatment=%ld, testDeviceIds=%@",
        requestConfiguration.maxAdContentRating, (long)requestConfiguration.ageRestrictedTreatment, requestConfiguration.testDeviceIdentifiers
    );
}

Dictionary PoingGodotAdMob::get_initialization_status() {
    return [ObjectToGodotDictionary convertGADInitializationStatusToDictionary: [GADMobileAds sharedInstance].initializationStatus];
}

void PoingGodotAdMob::set_ios_app_pause_on_background(bool pause) {
    [StaticVariablesHelper setPauseOnBackground:pause];
}

void PoingGodotAdMob::set_app_volume(float volume) {
    float clampedVolume = CLAMP(volume, 0.0f, 1.0f);
    [GADMobileAds sharedInstance].applicationVolume = (CGFloat)clampedVolume;
}

void PoingGodotAdMob::set_app_muted(bool muted) {
    [GADMobileAds sharedInstance].applicationMuted = muted;
}

void PoingGodotAdMob::set_publisher_first_party_id_enabled(bool enabled) {
    [[GADMobileAds sharedInstance].requestConfiguration setPublisherFirstPartyIDEnabled:enabled];
}

void PoingGodotAdMob::set_gad_has_consent_for_cookies(bool enabled) {
    [[NSUserDefaults standardUserDefaults] setInteger:(enabled ? 1 : 0) forKey:@"gad_has_consent_for_cookies"];
}

bool PoingGodotAdMob::get_gad_has_consent_for_cookies() {
    id val = [[NSUserDefaults standardUserDefaults] objectForKey:@"gad_has_consent_for_cookies"];
    if (val == nil) {
        return true;
    }
    return [val integerValue] == 1;
}

void PoingGodotAdMob::set_app_preference_int(String key, int value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    [[NSUserDefaults standardUserDefaults] setInteger:value forKey:nsKey];
}

int PoingGodotAdMob::get_app_preference_int(String key, int default_value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    id val = [[NSUserDefaults standardUserDefaults] objectForKey:nsKey];
    if (val == nil) {
        return default_value;
    }
    return (int)[val integerValue];
}

void PoingGodotAdMob::set_app_preference_string(String key, String value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    NSString *nsValue = [NSString stringWithUTF8String:value.utf8().get_data()];
    [[NSUserDefaults standardUserDefaults] setObject:nsValue forKey:nsKey];
}

String PoingGodotAdMob::get_app_preference_string(String key, String default_value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    id val = [[NSUserDefaults standardUserDefaults] objectForKey:nsKey];
    if (val == nil || ![val isKindOfClass:[NSString class]]) {
        return default_value;
    }
    return String([(NSString *)val UTF8String]);
}

void PoingGodotAdMob::set_app_preference_boolean(String key, bool value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    [[NSUserDefaults standardUserDefaults] setBool:value forKey:nsKey];
}

bool PoingGodotAdMob::get_app_preference_boolean(String key, bool default_value) {
    NSString *nsKey = [NSString stringWithUTF8String:key.utf8().get_data()];
    id val = [[NSUserDefaults standardUserDefaults] objectForKey:nsKey];
    if (val == nil) {
        return default_value;
    }
    return [val boolValue];
}

void PoingGodotAdMob::disable_sdk_crash_reporting() {
    [[GADMobileAds sharedInstance] disableSDKCrashReporting];
}

String PoingGodotAdMob::get_platform_version() {
    GADVersionNumber versionNumber = [GADMobileAds sharedInstance].versionNumber;
    NSString *versionString = [NSString stringWithFormat:@"%ld.%ld.%ld", (long)versionNumber.majorVersion, (long)versionNumber.minorVersion, (long)versionNumber.patchVersion];
    return String([versionString UTF8String]);
}

void PoingGodotAdMob::open_ad_inspector() {
    UIViewController *rootViewController = [UIApplication sharedApplication].keyWindow.rootViewController;
    [[GADMobileAds sharedInstance] presentAdInspectorFromViewController:rootViewController completionHandler:^(NSError *error){
        Dictionary resultDictionary;
        if (error != nil) {
            resultDictionary["code"] = (int64_t)[error code];
            resultDictionary["message"] = String([[error localizedDescription] UTF8String]);
            resultDictionary["domain"] = String([[error domain] UTF8String]);
        }
        emit_signal("on_ad_inspector_closed", resultDictionary);
    }];
}

void PoingGodotAdMob::_bind_methods() {
    ADD_SIGNAL(MethodInfo("on_initialization_complete", PropertyInfo(Variant::DICTIONARY, "initialization_status_dictionary")));
    ADD_SIGNAL(MethodInfo("on_ad_inspector_closed", PropertyInfo(Variant::DICTIONARY, "error_dictionary")));

    ClassDB::bind_method(D_METHOD("initialize"), &PoingGodotAdMob::initialize);
    ClassDB::bind_method(D_METHOD("set_request_configuration"), &PoingGodotAdMob::set_request_configuration);
    ClassDB::bind_method(D_METHOD("get_initialization_status"), &PoingGodotAdMob::get_initialization_status);
    ClassDB::bind_method(D_METHOD("set_ios_app_pause_on_background"), &PoingGodotAdMob::set_ios_app_pause_on_background);
    ClassDB::bind_method(D_METHOD("set_app_volume"), &PoingGodotAdMob::set_app_volume);
    ClassDB::bind_method(D_METHOD("set_app_muted"), &PoingGodotAdMob::set_app_muted);
    ClassDB::bind_method(D_METHOD("set_publisher_first_party_id_enabled"), &PoingGodotAdMob::set_publisher_first_party_id_enabled);
    ClassDB::bind_method(D_METHOD("set_gad_has_consent_for_cookies"), &PoingGodotAdMob::set_gad_has_consent_for_cookies);
    ClassDB::bind_method(D_METHOD("get_gad_has_consent_for_cookies"), &PoingGodotAdMob::get_gad_has_consent_for_cookies);
    ClassDB::bind_method(D_METHOD("set_app_preference_int", "key", "value"), &PoingGodotAdMob::set_app_preference_int);
    ClassDB::bind_method(D_METHOD("get_app_preference_int", "key", "default_value"), &PoingGodotAdMob::get_app_preference_int);
    ClassDB::bind_method(D_METHOD("set_app_preference_string", "key", "value"), &PoingGodotAdMob::set_app_preference_string);
    ClassDB::bind_method(D_METHOD("get_app_preference_string", "key", "default_value"), &PoingGodotAdMob::get_app_preference_string);
    ClassDB::bind_method(D_METHOD("set_app_preference_boolean", "key", "value"), &PoingGodotAdMob::set_app_preference_boolean);
    ClassDB::bind_method(D_METHOD("get_app_preference_boolean", "key", "default_value"), &PoingGodotAdMob::get_app_preference_boolean);
    ClassDB::bind_method(D_METHOD("disable_sdk_crash_reporting"), &PoingGodotAdMob::disable_sdk_crash_reporting);
    ClassDB::bind_method(D_METHOD("get_platform_version"), &PoingGodotAdMob::get_platform_version);
    ClassDB::bind_method(D_METHOD("open_ad_inspector"), &PoingGodotAdMob::open_ad_inspector);
};
