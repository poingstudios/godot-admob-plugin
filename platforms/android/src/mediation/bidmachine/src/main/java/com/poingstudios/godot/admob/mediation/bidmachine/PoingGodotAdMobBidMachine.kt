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

@file:Suppress("FunctionName")
package com.poingstudios.godot.admob.mediation.bidmachine

import io.bidmachine.BidMachine
import io.bidmachine.model.ConsentData
import org.godotengine.godot.Godot
import org.godotengine.godot.plugin.UsedByGodot

@Suppress("unused") // Instantiated by Android via AndroidManifest (AAR / Godot plugin)
class PoingGodotAdMobBidMachine(godot: Godot?) : org.godotengine.godot.plugin.GodotPlugin(godot) {
    private var gdprApplies: Boolean? = null
    private var gdprConsent: Boolean? = null
    private var gppString: String? = null
    private var gppSids: List<Int>? = null

    override fun getPluginName(): String {
        return this::class.simpleName.toString()
    }

    private fun applyConsentData() {
        val builder = ConsentData.Builder()
        gdprApplies?.let { builder.setGdprApplies(it) }
        gdprConsent?.let { builder.setGdprConsent(it) }
        gppString?.let { builder.setGppString(it) }
        gppSids?.let { builder.setGppSids(it) }
        BidMachine.setConsentData(builder.build())
    }

    @UsedByGodot
    fun set_subject_to_gdpr(subjectToGdpr: Boolean) {
        gdprApplies = subjectToGdpr
        applyConsentData()
    }

    @UsedByGodot
    fun set_consent_status(consentStatus: Boolean) {
        gdprConsent = consentStatus
        applyConsentData()
    }

    @UsedByGodot
    fun set_gpp(gppString: String, gppSids: IntArray) {
        this.gppString = gppString
        this.gppSids = gppSids.toList()
        applyConsentData()
    }
}
