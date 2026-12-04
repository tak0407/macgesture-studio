
#import "MGOptionsDefine.h"
#import "MacGesture-Swift.h"

@implementation MGOptionsDefine

static MGOptionsStore *store;

+ (void)load
{
    store = [MGOptionsStore new];
}

+ (void)setLineColor:(NSColor *)color {
    [store setLineColor:color];
}

+ (NSColor *)getLineColor {
    return [store lineColor];
}

+ (void)setPreviewColor:(NSColor *)color {
    [store setPreviewColor:color];
}

+ (NSColor *)getPreviewColor {
    return [store previewColor];
}

+ (void)setPreviewBgColor:(NSColor *)color {
    [store setPreviewBgColor:color];
}

+ (NSColor *)getPreviewBgColor {
    return [store previewBgColor];
}

+ (void)setNoteColor:(NSColor *)color {
    [store setNoteColor:color];
}

+ (NSColor *)getNoteColor {
    return [store noteColor];
}

+ (void)setNoteBgColor:(NSColor *)color {
    [store setNoteBgColor:color];
}

+ (NSColor *)getNoteBgColor {
    return [store noteBgColor];
}

+ (void)setPreviewPosition:(MGPreviewPosition)position {
    [store setPreviewPosition:position];
}

+ (MGPreviewPosition)getPreviewPosition {
    MGPreviewPosition position = (MGPreviewPosition)[store previewPosition];
    return (position != 0) ? position : MGPreviewPositionCenter;
}

+ (void)restoreDefaults {
    NSColor *defaultColor = [self defaultColor];
    NSColor *defaultBgColor = [self defaultBgColor];
    [self setLineColor:defaultColor];
    [self setPreviewColor:defaultColor];
    [self setPreviewBgColor:defaultBgColor];
    [self setNoteColor:defaultColor];
    [self setNoteBgColor:defaultBgColor];
    [self setPreviewPosition:MGPreviewPositionCenter];
}

+ (NSColor *)defaultColor {
    return [NSColor textColor];
}

+ (NSColor *)defaultBgColor {
    return [[NSColor textColor] colorWithAlphaComponent:0.1];
}

@end
