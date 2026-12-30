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
#import "BidMachinePoingConsentProvider.h"

PoingGodotAdMobBidMachine *PoingGodotAdMobBidMachine::instance = NULL;

PoingGodotAdMobBidMachine::PoingGodotAdMobBidMachine() {
    ERR_FAIL_COND(instance != NULL);
    
    instance = this;
    consent_provider = [[BidMachinePoingConsentProvider alloc] init];
}

void PoingGodotAdMobBidMachine::apply_consent_provider() {
    BidMachineSdk.consentProvider = consent_provider;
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
    consent_provider.gdprApplies = @(subject_to_gdpr);
    apply_consent_provider();
    NSLog(@"set bidmachine subject to gdpr: %d", subject_to_gdpr);
}

void PoingGodotAdMobBidMachine::set_consent_status(bool consent_status) {
    consent_provider.gdprConsent = @(consent_status);
    apply_consent_provider();
    NSLog(@"set bidmachine consent status: %d", consent_status);
}

void PoingGodotAdMobBidMachine::set_gpp(String gpp_string, PackedInt32Array gpp_sids) {
    NSString *gppStringNS = [NSString stringWithUTF8String:gpp_string.utf8().get_data()];
    NSMutableArray<NSNumber *> *gppSidsArray = [NSMutableArray arrayWithCapacity:gpp_sids.size()];
    for (int i = 0; i < gpp_sids.size(); i++) {
        [gppSidsArray addObject:@(gpp_sids[i])];
    }
    consent_provider.gppString = gppStringNS;
    consent_provider.gppSids = gppSidsArray;
    apply_consent_provider();
    NSLog(@"set bidmachine gpp: %@ sids: %@", gppStringNS, gppSidsArray);
}

void PoingGodotAdMobBidMachine::_bind_methods() {
    ClassDB::bind_method(D_METHOD("set_subject_to_gdpr"), &PoingGodotAdMobBidMachine::set_subject_to_gdpr);
    ClassDB::bind_method(D_METHOD("set_consent_status"), &PoingGodotAdMobBidMachine::set_consent_status);
    ClassDB::bind_method(D_METHOD("set_gpp"), &PoingGodotAdMobBidMachine::set_gpp);
}
