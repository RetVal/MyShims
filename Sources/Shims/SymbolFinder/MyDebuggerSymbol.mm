//
//  MyDebuggerSymbol.mm
//  MyShims
//

#include "MyDebuggerSymbol.h"

#import <mach-o/getsect.h>
#import <mach-o/loader.h>
#import <mach-o/dyld.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import <mach-o/nlist.h>

#ifdef __LP64__
typedef struct mach_header_64 mach_header_t;
typedef struct segment_command_64 segment_command_t;
typedef struct section_64 section_t;
typedef struct nlist_64 nlist_t;
#define LC_SEGMENT_ARCH_DEPENDENT LC_SEGMENT_64
#else
typedef struct mach_header mach_header_t;
typedef struct segment_command segment_command_t;
typedef struct section section_t;
typedef struct nlist nlist_t;
#define LC_SEGMENT_ARCH_DEPENDENT LC_SEGMENT
#endif

static uintptr_t findMachOHeader(NSString *name, intptr_t *vmaddr_slide) {
    const uint32_t image_count = _dyld_image_count();
    @autoreleasepool {
        for (uint32_t image_index = 0; image_index < image_count; image_index++) {
            const struct mach_header *mach_header = (const struct mach_header *)_dyld_get_image_header(image_index);
            if (![[@(_dyld_get_image_name(image_index)) lastPathComponent] isEqualToString:name]) {
                continue;
            }
            if (vmaddr_slide) {
                *vmaddr_slide = _dyld_get_image_vmaddr_slide(image_index);
            }
            return (uintptr_t)mach_header;
        }
    }
    return 0x0;
}

static struct segment_command_64 *find_segment_64(struct mach_header_64 *mh, const char *segname);

static struct load_command *find_load_command(struct mach_header_64 *mh, uint32_t cmd);

static struct segment_command_64 *find_segment_64(struct mach_header_64 *mh, const char *segname) {
    struct load_command *lc;
    struct segment_command_64 *seg, *foundseg = NULL;
    
    /* first load command begins straight after the mach header */
    lc = (struct load_command *)((uint64_t)mh + sizeof(struct mach_header_64));
    while ((uint64_t)lc < (uint64_t)mh + (uint64_t)mh->sizeofcmds) {
        if (lc->cmd == LC_SEGMENT_64) {
            /* evaluate segment */
            seg = (struct segment_command_64 *)lc;
            if (strcmp(seg->segname, segname) == 0) {
                foundseg = seg;
                break;
            }
        }
        
        /* next load command */
        lc = (struct load_command *)((uint64_t)lc + (uint64_t)lc->cmdsize);
    }
    
    return foundseg;
}

static struct load_command *find_load_command(struct mach_header_64 *mh,
                                              uint32_t cmd) {
    struct load_command *lc, *foundlc = NULL;
    
    /* first load command begins straight after the mach header */
    lc = (struct load_command *)((uint64_t)mh + sizeof(struct mach_header_64));
    while ((uint64_t)lc < (uint64_t)mh + (uint64_t)mh->sizeofcmds) {
        if (lc->cmd == cmd) {
            foundlc = (struct load_command *)lc;
            break;
        }
        
        /* next load command*/
        lc = (struct load_command *)((uint64_t)lc + (uint64_t)lc->cmdsize);
    }
    
    return foundlc;
}

static void *find_symbol(struct mach_header_64 *mh,
                         const intptr_t vmaddr_slide,
                         const char *name) {
    struct symtab_command *symtab = NULL;
    struct segment_command_64 *linkedit = NULL;
    struct nlist_64 *nl = NULL;
    void *strtab = NULL;
    void *addr = NULL;
    uint64_t i;
    
    /* check header (0xfeedfccf) */
    if (mh->magic != MH_MAGIC_64) {
        return NULL;
    }
    
    /* find the __LINKEDIT segment and LC_SYMTAB command */
    linkedit = find_segment_64(mh, SEG_LINKEDIT);
    if (!linkedit) {
        return NULL;
    }
    
    symtab = (struct symtab_command *)find_load_command(mh, LC_SYMTAB);
    if (!symtab) {
        return NULL;
    }
    
    /* walk the symbol table until we find a match */
    const uintptr_t linkedit_base = ((uintptr_t)vmaddr_slide + linkedit->vmaddr - linkedit->fileoff);
    int64_t strtab_addr = (int64_t)linkedit_base + symtab->stroff;
    int64_t symtab_addr = (int64_t)linkedit_base + symtab->symoff;
    
    strtab = (void *)strtab_addr;
    for (i = 0, nl = (struct nlist_64 *)symtab_addr;
         i < symtab->nsyms;
         i++, nl = (struct nlist_64 *)((int64_t)nl + sizeof(nlist_t))) {
        char *str = (char *)strtab + nl->n_un.n_strx;
        
        /// printf("[My][Debugger] sym: %s - %p\n", str, (void *)nl->n_value);
        if (strcmp(str, name) == 0) {
            addr = (void *)(nl->n_value + vmaddr_slide);
            break;
        }
    }
    
    return addr;
}

static
void *lookup_symbol(uintptr_t base_address, intptr_t vmaddr_slide, const char *symbol) {
    return find_symbol((struct mach_header_64 *)base_address, vmaddr_slide, symbol);
}

struct __MyDebuggerSymbolHandle {
    uint64_t version;
    uintptr_t address;
    intptr_t slide;
};

FOUNDATION_EXPORT
MyDebuggerSymbolHandle MyDebuggerOpenMachO(const char *name) {
    if (name == nullptr) {
        return nullptr;
    }
    __MyDebuggerSymbolHandle handle = {0};
    handle.version = MH_MAGIC_64;
    handle.address = findMachOHeader(@(name), &handle.slide);
    if (handle.address == 0) {
        return nullptr;
    }
    return new __MyDebuggerSymbolHandle(handle);
}

FOUNDATION_EXPORT
void *MyDebuggerFindSymbol(MyDebuggerSymbolHandle handle,
                                const char *symbol_name) {
    if (handle == nullptr || symbol_name == nullptr) {
        return nullptr;
    }
    if (handle->version != MH_MAGIC_64) {
        return nullptr;
    }
    return lookup_symbol(handle->address, handle->slide, symbol_name);
}

FOUNDATION_EXPORT
void MyDebuggerCloseHandle(MyDebuggerSymbolHandle handle) {
    if (handle == nullptr) {
        return;
    }
    if (handle->version != MH_MAGIC_64) {
        return;
    }
    delete handle;
}
