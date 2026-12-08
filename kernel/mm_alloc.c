/* =============================================================================================================================== */
/**
 * Manage main memory for user processes as a collection of fixed-size blocks.
 *
 * \file mm_alloc.c
 */
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/* INCLUDES */

#include <stdint.h>
#include <stdbool.h>

#include "kernel_stub.h"
#include "mm_alloc.h"
#include "types.h"
/* =============================================================================================================================== */





/* =============================================================================================================================== */
/* TYPES & STRUCTS */

/* For free blocks. */
typedef struct header {

  struct header* next;
  
} header_s;
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/* STATICS */

/* The head of the free list. */
header_s* free_list_head = NULL;
/* =============================================================================================================================== */



/* =============================================================================================================================== */
/**
 * Initialize main memory as a single free block.  If it is already initialized, do nothing.
 */
void mm_init () {

  /* Continue only if userspace memory is uninitialized. */
  if (free_list_head != NULL) return;

  /* Create as many blocks as possible, from the end of the kernel's space to the end of RAM, and add them to the free list. */
  /* Round the start up to a page boundary so that every frame is page-aligned. */
  address_t first_frame = (kernel_limit + BYTES_PER_PAGE - 1) & PAGE_NUMBER_MASK;
  for (address_t current = first_frame; current + BYTES_PER_PAGE <= RAM_limit; current += BYTES_PER_PAGE) {

    header_s* header = (header_s*)current;
    header->next   = free_list_head;
    free_list_head = header;

  }
    
} /* mm_init () */
/* =============================================================================================================================== */

bool map_page (pte_t** upt,
               address_t virtual_page,
               address_t physical_page,
               int permissions) {

  /*
   * Both page arguments are page-aligned ADDRESSES (e.g. 0x80001000), not page numbers.
   * A 32-bit virtual address splits as:  [31:22] UPT index | [21:12] LPT index | [11:0] offset
   */
  word_t upt_index = virtual_page >> 22;
  word_t lpt_index = (virtual_page >> 12) & 0x3FF;

  /*
   * Find the LPT for this UPT entry, creating it if the entry is empty.
   * A UPT entry is (LPT frame address | metadata).  The MMU checks its MAPPED, RESIDENT and
   * SREAD bits before following it, even in user mode, so those three must always be set.
   * The page's real permissions are enforced by the LPT entry alone.
   */
  address_t upt_entry = (address_t)upt[upt_index];
  pte_t*    lpt;
  if (upt_entry == 0) {
    lpt = (pte_t*)mm_allocate();                       /* Comes back zeroed: all 1024 PTEs unmapped. */
    if (lpt == NULL) {
      return false;
    }
    upt[upt_index] = (pte_t*)((address_t)lpt | PTE_MAPPED | PTE_RESIDENT | PTE_SREAD);
  } else {
    lpt = (pte_t*)PAGE_BASE(upt_entry);                /* Strip the metadata bits to get a usable pointer. */
  }

  /* Refuse to overwrite an existing mapping. */
  pte_t* pte = &lpt[lpt_index];
  if (pte->physical_page & PTE_MAPPED) {
    return false;
  }

  /*
   * Build the LPT entry:  frame address in [31:12], metadata in [11:0].
   * Only the six permission bits [7:2] are taken from the caller; MAPPED and RESIDENT are always
   * set here, and REFERENCED/DIRTY start clear because the MMU sets them.
   */
  pte->physical_page = PAGE_BASE(physical_page)
                     | PTE_MAPPED
                     | PTE_RESIDENT
                     | (permissions & PTE_PERMISSIONS_MASK);

  return true;

} /* map_page () */

/* =============================================================================================================================== */
address_t mm_allocate () {

  /* Ensure that user memory is initialized. */
  mm_init();

  /* Special case: No blocks are available. */
  if (free_list_head == NULL) {
    return 0;
  }

  /* Remove a block from the front of the list and return it. */
  header_s* header = free_list_head;
  free_list_head   = header->next;

  /* Zero the whole frame.  Page tables rely on this (0 = unmapped), and it keeps one process from seeing another's old data. */
  word_t* words = (word_t*)header;
  for (int i = 0; i < WORDS_PER_PAGE; i++) {
    words[i] = 0;
  }

  return (address_t)header;
  
} /* mm_allocate () */
/* =============================================================================================================================== */



/* =============================================================================================================================== */
void mm_deallocate (address_t block) {

  /* Do nothing if there is no block. */
  if (block == 0) return;

  /* Insert the block at the front of the free list. */
  header_s* header = (header_s*)block;
  header->next     = free_list_head;
  free_list_head   = header;
  
} /* mm_deallocate () */
/* =============================================================================================================================== */
