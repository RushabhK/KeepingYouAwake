//
//  KYAActivationToggleView.h
//  KeepingYouAwake
//

#import <Cocoa/Cocoa.h>

NS_ASSUME_NONNULL_BEGIN

/// A menu item view that displays the current activation state
/// next to a switch that turns it on or off.
@interface KYAActivationToggleView : NSView

/// The displayed activation state. Setting this value doesn't invoke the toggle handler.
@property (nonatomic, getter=isActivated) BOOL activated;

/// Called with the requested activation state when the user flips the switch.
@property (copy, nonatomic, nullable) void (^toggleHandler)(BOOL activated);

- (instancetype)init NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithFrame:(NSRect)frameRect NS_UNAVAILABLE;
- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
