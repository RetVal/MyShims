//
//  MyGetSelector.h
//  MyShims
//
//

#ifndef MyGetSelector_h
#define MyGetSelector_h

#import "metamacros.h"

#define _MY_GET_SELECTOR_COMPONENT_NAME(INDEX, COMPONENT) metamacro_concat(selectorComponent, INDEX)

#define _MY_GET_SELECTOR_COMPONENT_NAME_IN_ARRAY(INDEX, COMPONENT) metamacro_concat(selectorComponent, INDEX),

#define _MY_DECLARE_SELECTOR_COMPONENT(INDEX, ARG) NSString * _MY_GET_SELECTOR_COMPONENT_NAME(INDEX, ARG) = @#ARG

#define _MY_DECLARE_SELECTOR_COMPONENTS(...) metamacro_foreach(_MY_DECLARE_SELECTOR_COMPONENT, ; , __VA_ARGS__)

#define _MY_SYNTHESIZE_SELECTOR_COMPONENTS(...) [@[metamacro_foreach(_MY_GET_SELECTOR_COMPONENT_NAME_IN_ARRAY,  , __VA_ARGS__)] componentsJoinedByString: @""]

#define MY_GET_SELECTOR(...) ^SEL(void) { \
    static dispatch_once_t onceToken; \
    static SEL sel = nil; \
    dispatch_once(&onceToken, ^{ \
        @autoreleasepool { \
            _MY_DECLARE_SELECTOR_COMPONENTS(__VA_ARGS__); \
            sel = sel_getUid([_MY_SYNTHESIZE_SELECTOR_COMPONENTS(__VA_ARGS__) UTF8String]); \
        } \
    }); \
    return sel; \
}()


#endif /* MyGetSelector_h */
