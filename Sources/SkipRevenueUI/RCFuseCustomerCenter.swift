// Copyright 2023–2026 Skip
// SPDX-License-Identifier: MPL-2.0

#if !SKIP_BRIDGE
import Foundation
import SwiftUI
#if !SKIP
#if os(iOS)
import RevenueCatUI
#endif
#else
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.ui.Modifier
import com.revenuecat.purchases.ui.revenuecatui.customercenter.CustomerCenter
#endif

/// RevenueCat's Customer Center, for managing, cancelling, restoring and
/// refunding purchases.
///
/// - iOS: `RevenueCatUI.CustomerCenterView`, with its own navigation stack.
/// - Android: the `CustomerCenter` composable.
/// - macOS: empty, because RevenueCat marks Customer Center unavailable there.
///
/// RevenueCat must be configured before this view is shown.
public struct RCFuseCustomerCenter: View {
    let onDismiss: () -> Void

    /// - Parameter onDismiss: Called when the user taps the close button. The
    ///   caller is responsible for removing the view.
    public init(onDismiss: @escaping () -> Void) {
        self.onDismiss = onDismiss
    }

    public var body: some View {
        #if os(Android)
        ComposeView { _ in
            CustomerCenter(modifier: Modifier.fillMaxSize(), onDismiss: onDismiss)
        }
        #elseif os(iOS)
        CustomerCenterView(
            navigationOptions: CustomerCenterNavigationOptions(onCloseHandler: onDismiss)
        )
        #else
        EmptyView()
        #endif
    }
}

#endif // !SKIP_BRIDGE
