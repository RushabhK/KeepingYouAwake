//
//  KYAActivationToggleView.m
//  KeepingYouAwake
//

#import "KYAActivationToggleView.h"
#import <KYACommon/KYACommon.h>
#import "KYALocalizedStrings.h"

static const CGFloat KYAActivationToggleViewVerticalInset = 6.0f;
static const CGFloat KYAActivationToggleViewMinimumSpacing = 24.0f;

@interface KYAActivationToggleView ()
@property (nonatomic) NSTextField *statusLabel;
@property (nonatomic) NSSwitch *activationSwitch;
@end

@implementation KYAActivationToggleView

- (instancetype)init
{
    self = [super initWithFrame:NSZeroRect];
    if(self)
    {
        [self configureSubviews];
        self.activated = NO;
    }
    return self;
}

- (void)configureSubviews
{
    Auto titleLabel = [NSTextField labelWithString:@"KeepingYouAwake"];
    titleLabel.font = [NSFont systemFontOfSize:NSFont.systemFontSize weight:NSFontWeightSemibold];
    
    Auto statusLabel = [NSTextField labelWithString:@""];
    statusLabel.font = [NSFont systemFontOfSize:NSFont.smallSystemFontSize];
    statusLabel.textColor = NSColor.secondaryLabelColor;
    self.statusLabel = statusLabel;
    
    Auto labels = [NSStackView stackViewWithViews:@[titleLabel, statusLabel]];
    labels.orientation = NSUserInterfaceLayoutOrientationVertical;
    labels.alignment = NSLayoutAttributeLeading;
    labels.spacing = 1.0f;
    labels.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:labels];
    
    Auto activationSwitch = [NSSwitch new];
    activationSwitch.target = self;
    activationSwitch.action = @selector(activationSwitchDidChange:);
    activationSwitch.accessibilityLabel = titleLabel.stringValue;
    activationSwitch.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:activationSwitch];
    self.activationSwitch = activationSwitch;
    
    // Align with the content of regular menu items
    AutoVar horizontalInset = 14.0f;
    if(@available(macOS 26.0, *))
    {
        horizontalInset = 16.0f;
    }
    
    [NSLayoutConstraint activateConstraints:@[
        [labels.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:horizontalInset],
        [labels.topAnchor constraintEqualToAnchor:self.topAnchor constant:KYAActivationToggleViewVerticalInset],
        [labels.bottomAnchor constraintEqualToAnchor:self.bottomAnchor constant:-KYAActivationToggleViewVerticalInset],
        [activationSwitch.leadingAnchor constraintGreaterThanOrEqualToAnchor:labels.trailingAnchor constant:KYAActivationToggleViewMinimumSpacing],
        [activationSwitch.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-horizontalInset],
        [activationSwitch.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
    ]];
}

#pragma mark - Activation State

- (void)setActivated:(BOOL)activated
{
    _activated = activated;
    
    self.activationSwitch.state = activated ? NSControlStateValueOn : NSControlStateValueOff;
    self.statusLabel.stringValue = activated ? KYA_L10N_PREVENTING_SLEEP_INDEFINITELY_TITLE : KYA_L10N_ALLOWING_SLEEP_TITLE;
    
    // The menu sizes itself based on the frame of the view
    // and stretches it to the width of the widest menu item.
    self.autoresizingMask = NSViewWidthSizable;
    Auto fittingSize = self.fittingSize;
    [self setFrameSize:NSMakeSize(MAX(NSWidth(self.frame), fittingSize.width), fittingSize.height)];
}

- (void)activationSwitchDidChange:(NSSwitch *)sender
{
    BOOL activated = (sender.state == NSControlStateValueOn);
    self.activated = activated;
    
    if(self.toggleHandler)
    {
        self.toggleHandler(activated);
    }
}

@end
