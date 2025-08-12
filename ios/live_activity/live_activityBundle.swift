//
//  live_activityBundle.swift
//  live_activity
//
//  Created by 지선의 on 8/9/25.
//

import WidgetKit
import SwiftUI

@available(iOS 16.1, *)
@main
struct LiveActivityBundle: WidgetBundle {
    @WidgetBundleBuilder
    var body: some Widget {
        activityLiveActivity()
    }
}