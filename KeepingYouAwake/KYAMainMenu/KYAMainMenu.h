//
//  KYAMainMenu.h
//  KeepingYouAwake
//
//  Created by Marcel Dierkes on 12.02.22.
//  Copyright © 2022 Marcel Dierkes. All rights reserved.
//

#import <Cocoa/Cocoa.h>

NS_ASSUME_NONNULL_BEGIN

/// Creates a main menu with an activation toggle, common commands like
/// Quit, Settings… and the activation durations sub menu.
/// @param activationToggleView A view that is displayed as first menu item
/// @param activationDurationsSubMenu An activation durations sub menu
NSMenu *KYACreateMainMenu(NSView *activationToggleView, NSMenu *activationDurationsSubMenu);

NS_ASSUME_NONNULL_END
