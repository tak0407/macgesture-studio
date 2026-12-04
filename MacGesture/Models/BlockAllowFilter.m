//
// Created by zcw on 15/12/15.
// Copyright (c) 2015 MacGesture. All rights reserved.
//

#import "BlockAllowFilter.h"
#import "MacGesture-Swift.h"

static BlockAllowFilter *filterSingle;

@implementation BlockAllowFilter {
    MGBlockAllowFilterStore *_store;
}

+ (BlockAllowFilter *)current {
    if (!filterSingle) {
        filterSingle = [BlockAllowFilter new];
    }
    
    return filterSingle;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _store = [MGBlockAllowFilterStore new];
    }
    return self;
}

- (BOOL)isInAllowListMode {
    return _store.isInAllowListMode;
}

- (void)setIsInAllowListMode:(BOOL)isInAllowListMode {
    _store.isInAllowListMode = isInAllowListMode;
}

- (NSArray *)blockList {
    return _store.blockList;
}

- (void)setBlockList:(NSArray *)blockList {
    _store.blockList = blockList;
}

- (NSString *)blockListText {
    return _store.blockListText;
}

- (void)setBlockListText:(NSString *)blockListText {
    _store.blockListText = blockListText;
}

- (NSArray *)allowList {
    return _store.allowList;
}

- (void)setAllowList:(NSArray *)allowList {
    _store.allowList = allowList;
}

- (NSString *)allowListText {
    return _store.allowListText;
}

- (void)setAllowListText:(NSString *)allowListText {
    _store.allowListText = allowListText;
}

- (BOOL)shouldHookMouseEventForApp:(NSString *)bundleName {
    return [_store shouldHookMouseEventForApp:bundleName];
}

- (void)compatibleProcedureWithPreviousVersionBlockRules {
    [_store compatibleProcedureWithPreviousVersionBlockRules];
}

@end
