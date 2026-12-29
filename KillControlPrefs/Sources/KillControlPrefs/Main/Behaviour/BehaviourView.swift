//
//  BehaviourView.swift
//  KillControlPrefs
//

import Comet
import GSCore
import SwiftUI

struct BehaviourView: View {
    @EnvironmentObject var preferenceStorage: PreferenceStorage

    var body: some View {
        Form {
            switcherSection
            lockSection
            killRuleSection
            openRuleSection
            whitelistSection
        }
        .navigationTitle(Copy.behaviour)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                AlertRespringButton()
            }
        }
    }
}

private extension BehaviourView {
    var switcherSection: some View {
        Section {
            toggle(Copy.swipeDown, Copy.swipeDownDesc, isOn: $preferenceStorage.swipeDownKillsAll)
            if preferenceStorage.swipeDownKillsAll {
                toggle(Copy.ask, Copy.askDesc, isOn: $preferenceStorage.asksBeforeKilling)
            }
        } header: {
            Text(Copy.switcher)
        }
    }

    var lockSection: some View {
        Section {
            toggle(Copy.killAfterLock, Copy.killAfterLockDesc, isOn: $preferenceStorage.killsAfterLock)
            if preferenceStorage.killsAfterLock {
                toggle(Copy.lockButton, Copy.lockButtonDesc, isOn: $preferenceStorage.needsLockButton)
                toggle(Copy.onlyChosen, Copy.onlyChosenDesc, isOn: $preferenceStorage.onlyKillsChosenWhenLocked)
                if preferenceStorage.onlyKillsChosenWhenLocked {
                    AppPicker(
                        selectedAppIdentifiers: $preferenceStorage.chosenWhenLocked,
                        title: Copy.killTheseApps,
                        visibleApplicationGroup: .all
                    )
                }
                toggle(Copy.gracePeriod, Copy.gracePeriodDesc, isOn: $preferenceStorage.hasGracePeriod)
                if preferenceStorage.hasGracePeriod {
                    Picker(Copy.gracePeriod, selection: $preferenceStorage.gracePeriodUnit) {
                        ForEach(GracePeriodUnit.allCases, id: \.rawValue) {
                            Text($0.title)
                                .tag($0.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                    DetailedSlider(value: $preferenceStorage.gracePeriod, range: 1...100, title: Copy.killAfter)
                }
            }
        } header: {
            Text(Copy.deviceLock)
        } footer: {
            Text(Copy.deviceLockFooter)
        }
    }

    var killRuleSection: some View {
        Section {
            toggle(Copy.killRule, Copy.killRuleDesc, isOn: $preferenceStorage.isKillRuleEnabled)
            if preferenceStorage.isKillRuleEnabled {
                AppPicker(
                    selectedAppIdentifier: $preferenceStorage.killRuleTrigger,
                    title: Copy.whenThisOpens,
                    visibleApplicationGroup: .all
                )
                AppPicker(
                    selectedAppIdentifiers: $preferenceStorage.killRuleTargets,
                    title: Copy.killTheseApps,
                    visibleApplicationGroup: .all
                )
            }
        } header: {
            Text(Copy.rules)
        }
    }

    var openRuleSection: some View {
        Section {
            toggle(Copy.openRule, Copy.openRuleDesc, isOn: $preferenceStorage.isOpenRuleEnabled)
            if preferenceStorage.isOpenRuleEnabled {
                AppPicker(
                    selectedAppIdentifier: $preferenceStorage.openRuleTrigger,
                    title: Copy.whenThisOpens,
                    visibleApplicationGroup: .all
                )
                AppPicker(
                    selectedAppIdentifiers: $preferenceStorage.openRuleTargets,
                    title: Copy.openTheseApps,
                    visibleApplicationGroup: .all
                )
            }
        }
    }

    var whitelistSection: some View {
        Section {
            AppPicker(
                selectedAppIdentifiers: $preferenceStorage.whitelist,
                title: Copy.whitelist,
                visibleApplicationGroup: .all
            )
            toggle(Copy.nowPlaying, Copy.nowPlayingDesc, isOn: $preferenceStorage.excludesNowPlaying)
            toggle(Copy.preventSwipe, Copy.preventSwipeDesc, isOn: $preferenceStorage.preventsSwipe)
            toggle(Copy.gesture, Copy.gestureDesc, isOn: $preferenceStorage.usesWhitelistGesture)
            if preferenceStorage.usesWhitelistGesture {
                Picker(Copy.gesture, selection: $preferenceStorage.whitelistTouches) {
                    Text(Copy.oneFinger)
                        .tag(1)
                    Text(Copy.twoFingers)
                        .tag(2)
                }
                .pickerStyle(.segmented)
            }
        } header: {
            Text(Copy.whitelist)
        } footer: {
            Text(Copy.whitelistFooter)
        }
    }

    func toggle(_ title: String, _ subtitle: String, isOn: Binding<Bool>) -> some View {
        Toggle(isOn: isOn.animation()) {
            SubtitleText(title: title, subtitle: subtitle)
        }
    }
}

struct BehaviourView_Previews: PreviewProvider {
    static var previews: some View {
        BehaviourView()
            .environmentObject(PreferenceStorage())
    }
}
