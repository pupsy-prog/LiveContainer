//
//  utils.m
//  IcContainer
//
//  Created by s s on 2026/1/23.
//
@import Foundation;
@import ObjectiveC;
#import "../IcContainer/UIKitPrivate.h"
#import "../IcContainer/utils.h"

bool lsApplicationWorkspaceCanOpenURL(NSURL* url) {
    LSApplicationWorkspace* workspace = [PrivClass(LSApplicationWorkspace) defaultWorkspace];
    NSError* error;
    BOOL success = [workspace isApplicationAvailableToOpenURL:url error:&error];
    return success;
}
