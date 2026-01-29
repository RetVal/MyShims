//
//  CGPathRandomAccessElement.hpp
//  Pods
//
//
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

#ifndef CGPathRandomAccessElement_h
#define CGPathRandomAccessElement_h

struct CGPathRandomAccessElement {
    size_t points_begin_index;
    bool is_curve;
};

#endif /* CGPathRandomAccessElement_h */
