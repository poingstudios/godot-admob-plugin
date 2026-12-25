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

#ifndef PoingGodotAdMobConsentInformation_h
#define PoingGodotAdMobConsentInformation_h

#include <UserMessagingPlatform/UMPConsentInformation.h>
#import "converters/GodotDictionaryToObject.h"
#import "converters/ObjectToGodotDictionary.h"

class PoingGodotAdMobConsentInformation : public Object {
    GDCLASS(PoingGodotAdMobConsentInformation, Object);

    static PoingGodotAdMobConsentInformation *instance;
    static void _bind_methods();

public:
    int get_consent_status();
    bool get_is_consent_form_available();
    int get_privacy_options_requirement_status();
    bool can_request_ads();
    void update(Dictionary consentRequestParametersDictionary);
    void reset();

    static PoingGodotAdMobConsentInformation *get_singleton();

    PoingGodotAdMobConsentInformation();
    ~PoingGodotAdMobConsentInformation();
};


#endif /* PoingGodotAdMobConsentInformation_h */
