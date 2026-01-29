//
//  __CGPathParseString.m
//  MyShims
//

#import "__CGPathParseString.h"

BOOL __CGPathParseString(CGMutablePathRef path, const char *utf8CString, const NSInteger length) {
    CGFloat points[6] = {0};
    NSInteger pointsOffset = 0;
    char *currentPtr = (char *)utf8CString;
    const char *endPtr = utf8CString + length;
    while (currentPtr < endPtr) {
        const char current = *currentPtr;
        if (current >= '0' && current <= '9') {
            points[pointsOffset] = strtod(currentPtr, &currentPtr);
            pointsOffset += 1;
        } else if (current == ' ') {
            currentPtr += 1;
            continue;
        } else if (current == 'm' && pointsOffset == 2) {
            currentPtr += 1;
            CGPathMoveToPoint(path, nil, points[0], points[1]);
            pointsOffset = 0;
        } else if (current == 'l' && pointsOffset == 2) {
            currentPtr += 1;
            CGPathAddLineToPoint(path, nil, points[0], points[1]);
            pointsOffset = 0;
        } else if (current == 'h' && pointsOffset == 0) {
            currentPtr += 1;
            CGPathCloseSubpath(path);
            pointsOffset = 0;
        } else if (current == 'q' && pointsOffset == 4) {
            currentPtr += 1;
            CGPathAddQuadCurveToPoint(path, nil, points[0], points[1], points[2], points[3]);
            pointsOffset = 0;
        } else if (current == 'c' && pointsOffset == 6) {
            currentPtr += 1;
            CGPathAddCurveToPoint(path, nil, points[0], points[1], points[2], points[3], points[4], points[5]);
            pointsOffset = 0;
        } else if (currentPtr == (void *)0) {
            currentPtr += 1;
        } else {
            return NO;
        }
    }
    return YES;
}
