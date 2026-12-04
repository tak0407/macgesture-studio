//
//  AppleScriptsList.m
//  MacGesture
//
//  Created by iMac on 3/19/16.
//  Copyright © 2016 Codefalling. All rights reserved.
//

#import "AppleScriptsList.h"
#import "MacGesture-Swift.h"

@implementation AppleScriptsList {
    MGAppleScriptsStore *_store;
}

// From http://stackoverflow.com/questions/7997594/singleton-with-arc
+ (AppleScriptsList *)sharedAppleScriptsList {
    static dispatch_once_t pred;
    static AppleScriptsList *sharedInstance = nil;
    dispatch_once(&pred, ^{
        sharedInstance = [[self alloc] init];
    });
    return sharedInstance;
}

- (void)reInit {
    [_store reInit];
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _store = [[MGAppleScriptsStore alloc] init];
    }
    
    return self;
}

- (NSMutableArray<NSMutableDictionary *> *)appleScriptsList {
    return _store.appleScriptsList;
}

- (void)setAppleScriptsList:(NSMutableArray<NSMutableDictionary *> *)appleScriptsList {
    _store.appleScriptsList = appleScriptsList ?: [NSMutableArray array];
}

- (NSData *)nsData {
    return _store.nsData;
}

- (void)save {
    [_store save];
}

- (NSInteger)count {
    return _store.count;
}

- (NSString *)titleAtIndex:(NSUInteger)index {
    return [_store titleAtIndex:(NSInteger)index];
}

- (NSString *)scriptAtIndex:(NSUInteger)index {
    return [_store scriptAtIndex:(NSInteger)index];
}

- (NSString *)idAtIndex:(NSUInteger)index {
    return [_store idAtIndex:(NSInteger)index];
}

- (NSString *)getScriptById:(NSString *)id {
    return [_store getScriptById:id];
}

- (NSInteger)getIndexById:(NSString *)id {
    return [_store getIndexById:id];
}

- (void)setScriptAtIndex:(NSUInteger)index script:(NSString *)script {
    [_store setScriptAtIndex:(NSInteger)index script:script];
}

- (void)setTitleAtIndex:(NSUInteger)index title:(NSString *)title {
    [_store setTitleAtIndex:(NSInteger)index title:title];
}

- (void)addAppleScript:(NSString *)title
                script:(NSString *)script {
    [_store addAppleScript:title script:script];
}

- (void)removeAtIndex:(NSUInteger)index {
    [_store removeAtIndex:(NSInteger)index];
}

@end
