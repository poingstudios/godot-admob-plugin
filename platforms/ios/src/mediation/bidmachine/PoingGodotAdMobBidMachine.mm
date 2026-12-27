// MIT License
//
// Copyright (c) 2026-present Poing Studios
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

#import "PoingGodotAdMobBidMachine.h"
#import <BidMachine/BidMachine-Swift.h>

@interface PoingBidMachineConsentProvider : NSObject <BidMachineConsentProvider>
@property (nonatomic, strong, nullable) NSNumber *coppa;
@property (nonatomic, strong, nullable) NSNumber *gdprApplies;
@property (nonatomic, strong, nullable) NSNumber *gdprConsent;
@property (nonatomic, strong, nullable) NSNumber *nonPersonalized;
@property (nonatomic, copy, nullable) NSString *gppString;
@property (nonatomic, copy, nullable) NSArray<NSNumber *> *gppSids;
@end

@implementation PoingBidMachineConsentProvider
@end

static NSNumber *s_gdprApplies = nil;
static NSNumber *s_gdprConsent = nil;

static void apply_bidmachine_consent_provider() {
    PoingBidMachineConsentProvider *provider = [[PoingBidMachineConsentProvider alloc] init];
    provider.gdprApplies = s_gdprApplies;
    provider.gdprConsent = s_gdprConsent;
    BidMachineSdk.consentProvider = provider;
}

PoingGodotAdMobBidMachine *PoingGodotAdMobBidMachine::instance = NULL;

PoingGodotAdMobBidMachine::PoingGodotAdMobBidMachine() {
    ERR_FAIL_COND(instance != NULL);
    
    instance = this;
}

PoingGodotAdMobBidMachine::~PoingGodotAdMobBidMachine() {
    if (instance == this) {
        instance = NULL;
    }
}

PoingGodotAdMobBidMachine *PoingGodotAdMobBidMachine::get_singleton() {
    return instance;
}

void PoingGodotAdMobBidMachine::set_subject_to_gdpr(bool subject_to_gdpr) {
    s_gdprApplies = @(subject_to_gdpr);
    apply_bidmachine_consent_provider();
    NSLog(@"set bidmachine subject to gdpr: %d", subject_to_gdpr);
}

void PoingGodotAdMobBidMachine::set_consent_status(bool consent_status) {
    s_gdprConsent = @(consent_status);
    apply_bidmachine_consent_provider();
    NSLog(@"set bidmachine consent status: %d", consent_status);
}

void PoingGodotAdMobBidMachine::set_us_privacy_string(String us_privacy_string) {
    // US Privacy string setter was removed in BidMachine SDK 4.0.0.
    NSLog(@"Warning: set_us_privacy_string is no longer supported in BidMachine SDK 4.0.0");
}

void PoingGodotAdMobBidMachine::_bind_methods() {
    ClassDB::bind_method(D_METHOD("set_subject_to_gdpr"), &PoingGodotAdMobBidMachine::set_subject_to_gdpr);
    ClassDB::bind_method(D_METHOD("set_consent_status"), &PoingGodotAdMobBidMachine::set_consent_status);
    ClassDB::bind_method(D_METHOD("set_us_privacy_string"), &PoingGodotAdMobBidMachine::set_us_privacy_string);
}
