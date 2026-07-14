#!/usr/bin/env zsh

# lockscreen.sh
#
# DEPRECATED (2026): the original version of this script compiled a small
# Objective-C program that called a private method inside Keychain Access's
# Keychain.menu bundle. That bundle was removed from macOS in Catalina, so
# the old approach no longer works. Kept below for historical reference.
#
# Modern ways to lock the screen on Apple Silicon Macs:
#   - Keyboard shortcut: Ctrl + Cmd + Q  (built in since High Sierra)
#   - Touch ID button press-and-hold / Apple menu > Lock Screen
#   - CLI without extra permissions (locks by sleeping the display, which
#     locks if "require password after sleep" is enabled):
#       pmset displaysleepnow

# The `afk` alias in .aliases now uses this:
pmset displaysleepnow

# ------------------------------------------------------------------
# ORIGINAL (DEPRECATED) IMPLEMENTATION — does not work on modern macOS
# ------------------------------------------------------------------
## Place to leave built program
#cd ~/scripts/
#
## Create the source file
#cat > main.m <<END_OF_FILE
#
##import <objc/runtime.h>
##import <Foundation/Foundation.h>
#
#int main () {
#    NSBundle *bundle = [NSBundle bundleWithPath:@"/Applications/Utilities/Keychain Access.app/Contents/Resources/Keychain.menu"];
#    Class principalClass = [bundle principalClass];
#    id instance = [[principalClass alloc] init];
#    [instance performSelector:@selector(_lockScreenMenuHit:) withObject:nil];
#    return 0;
#}
#
#END_OF_FILE
#
## Compile the source file
#clang -framework Foundation main.m -o lockscreen
#rm main.m
