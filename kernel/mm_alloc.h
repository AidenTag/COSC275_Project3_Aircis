/* =============================================================================================================================== */
/* Avoid multiple inclusion. */

#if !defined (_MM_ALLOC_H)
#define _MM_ALLOC_H
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/* INCLUDES */

#include <stdbool.h>

#include "types.h"
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/* MACROS */

/** The standard block size (bytes). */
#define MM_BLOCK_SIZE BYTES_PER_PAGE

/* PTE metadata bits (the low 12 bits of every page table entry). */
#define PTE_MAPPED     0x001   /* [0]   The mapping is valid. */
#define PTE_RESIDENT   0x002   /* [1]   The page is in RAM. */
#define PTE_SREAD      0x004   /* [4:2] Supervisor permissions. */
#define PTE_SWRITE     0x008
#define PTE_SEXEC      0x010
#define PTE_UREAD      0x020   /* [7:5] User permissions. */
#define PTE_UWRITE     0x040
#define PTE_UEXEC      0x080
#define PTE_REFERENCED 0x100   /* [8]   Set by the MMU. */
#define PTE_DIRTY      0x200   /* [9]   Set by the MMU. */

/* All six permission bits, [7:2]. */
#define PTE_PERMISSIONS_MASK 0x0FC
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/* PROTOTYPES */

/**
 * Allocate a block of main memory for a process's space.
 *
 * \return the address of a block or `0` if no block is available.
 */
address_t mm_allocate ();

/**
 * Free an allocated block of main memory, reclaiming it for later re-use.
 *
 * \param base  The base address of a block of memory previously allocated by `mm_allocate()`.
 */
void mm_deallocate (address_t base);

/**
 * Map one virtual page to one physical page frame in the given page table.
 *
 * \param upt            The upper page table (the physical address of its frame).
 * \param virtual_page   The page-aligned virtual address to map.
 * \param physical_page  The page-aligned physical address of the frame.
 * \param permissions    A bitwise-OR of `PTE_SREAD`, `PTE_SWRITE`, ..., `PTE_UEXEC`.
 * \return `true` on success; `false` if the page was already mapped or an LPT couldn't be allocated.
 */
bool map_page (pte_t** upt, address_t virtual_page, address_t physical_page, int permissions);
/* =============================================================================================================================== */



/* =============================================================================================================================== */
#endif /* _MM_ALLOC_H */
/* =============================================================================================================================== */
