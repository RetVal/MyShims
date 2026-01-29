#ifndef CGPathRandomAccess_hpp
#define CGPathRandomAccess_hpp

#include <CoreGraphics/CoreGraphics.h>
#include "clipper.hpp"
#include "CGPathRandomAccessSubpath.hpp"
#include "CGPathOutputFiltering.hpp"
#include "CGPathRandomAccessElement.hpp"

struct CGPathRandomAccessState {
    size_t index;
    bool is_positive_order;
    size_t subpath_index;
    double range_begin;
    double range_end;
    
    CGPathRandomAccessState()
            : index(0)
            , is_positive_order(false)
            , subpath_index(0)
            , range_begin(0)
            , range_end(0)
        {}
};

struct CGPathRandomAccess {
    
    std::vector<std::vector<My::ClipperLib::IntPoint>> 
    clipper_paths_for_subpath_range(CFRange range, 
                                  CGAffineTransform transform, 
                                  bool closePath) const;
    
    CFRange add_path(const CGPath* path, 
                 CGAffineTransform transform, 
                 bool isClosed);
    
    CGPathRef new_cgpath_from_clipper(
        const std::vector<std::vector<My::ClipperLib::IntPoint>>& clipperPaths,
        CGAffineTransform transform) const;
    
    CGPathRandomAccessState state_at_point(
        const std::vector<My::ClipperLib::IntPoint>& clipperPath,
        size_t index) const;
    
    void recreate_path_from_clipper(
        const std::vector<My::ClipperLib::IntPoint>& clipperPath,
        CGAffineTransform srcTransform,
        CGAffineTransform dstTransform,
        CGPathOutputFiltering& filtering,
        bool closeSubpath) const;

private:
    std::vector<CGPathRandomAccessSubpath> subpaths;
    void processPathElement(const CGPathElement* element);
    CGPoint convertClipperPoint(const My::ClipperLib::IntPoint& pt,
                              CGAffineTransform transform) const;
    static constexpr CGFloat kClipperScale = 1000.0;
};

#endif /* CGPathRandomAccess_hpp */
