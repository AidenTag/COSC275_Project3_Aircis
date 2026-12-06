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
  for (address_t current = kernel_limit; current < RAM_limit; current += MM_BLOCK_SIZE) {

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
    pte_t* lpt = upt[virtual_page >> 10]; // the first 10 bits of the virtual page number are used to index into the page table
    if (lpt == NULL) {
      lpt = (pte_t*)mm_allocate();

      if (lpt == NULL) {
        return false; // allocation failed
      }
    }
    if (lpt[virtual_page & 0x3FF].physical_page != 0) { // if the physical page is already mapped, return false
      return false; // page is already mapped
    }
    // otherwise write the physical page and permissions to the page table entry
    lpt[virtual_page & 0x3FF].physical_page = physical_page; // the last 10 bits of the virtual page number are used to index into the page table
    // now, since the physical addresses are page aligned, we change the last 12 bits of the physical address to the permissions bits

    // the first of these 12 bits is the mapped bit, which is set to 1 to indicate that the page is mapped
    lpt[virtual_page & 0x3FF].physical_page |= 0x1; // set the mapped bit to 1

    // the second of these is resident bit, which is set to 1 to indicate that the page is resident in memory (I think)
    lpt[virtual_page & 0x3FF].physical_page |= 0x2; // set the resident bit to 1

    // 2-7 bits are the permissions bits, which are set to the 6 least significant bits of the permissions argument
    lpt[virtual_page & 0x3FF].physical_page |= (permissions & 0xFC); // set the permissions bits in the last 6 bits of the physical address


    upt[virtual_page >> 10] = lpt; // update the page table pointer in the upper-level page table
    return true;
}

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
  header->next     = NULL;
  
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
