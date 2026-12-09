

/* =============================================================================================================================== */
/* INCLUDES */

#include <stdbool.h>
#include <stdint.h>

#include "directory.h"
#include "heap_alloc.h"
#include "kernel.h"
#include "kernel_stub.h"
#include "mm_alloc.h"
#include "superblock.h"
#include "types.h"
#include "utility.h"
#include "bitmap.h"
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/* CONSTANTS */

#define INIT_ROM_NUMBER 3

#define SYSCALL_NOOP 0xca110000
#define SYSCALL_EXIT 0xca110001
#define SYSCALL_PRINT 0xca110002
#define SYSCALL_RUN 0xca110003
#define SYSCALL_GETLENGTH 0xca110004
#define SYSCALL_GETDIR 0xca110005
#define SYSCALL_READ 0xca110006
#define SYSCALL_WRITE 0xca110007
#define SYSCALL_CREATE 0xca110008
#define SYSCALL_DELETE 0xca110009
#define SYSCALL_RENAME 0xca11000a
#define SYSCALL_INVALID_CODE -1

#define RUN_ERROR_NO_FILE -1
#define RUN_ERROR_HEAP_ALLOC -2
#define RUN_ERROR_MM_ALLOC -3
#define RUN_ERROR_TOO_LARGE -4

#define DT_BASE 0x1000
#define DT_NONE_TYPE 0 /* none_device_code in kernel_stub.asm */

/**
 * The offset of where `a0` is stored on the preservation stack relative to `sp`.  `a0 = x10`, so it is the 10th register,
 * subtracting the 2 that are not preserved (`zero` and `sp` itself), plus 1 for starting one full word back from `sp`.
 */
#define PRESERVED_A0_OFFSET (-(10 - 2 + 1) * BYTES_PER_WORD)

#define SCHEDULER_QUANTUM 0x100

#define INIT_FILENAME "init.vmx"

#define MAX_FILENAME_LENGTH 60
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/* TYPES */

typedef struct process
{
  struct process *next;
  struct process *prev;
  pte_t **upt; // CHANGE THIS TO POINT TO UPT
  word_t epc;
  word_t sp;
  word_t id;
  filename_t executable;
} process_s;

typedef char filename_t[60];
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/* GLOBALS */

/** The currently active process. */
process_s *current_process = NULL;

/** The next available process ID. */
word_t next_process_ID = 0;

/** The loaded superblock. */
superblock_s *superblock = NULL;

/** The loaded directory inode. */
inode_s *directory_inode = NULL;

/** The loaded directory. */
directory_entry_s *directory_entries = NULL;

pte_t **kernel_upt = NULL;
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Insert a new process after the current one in the process list.
 *
 * \param process The new process to insert.
 */
void insert_process(process_s *process)
{

  /* Special case: This is the first process. */
  if (current_process == NULL)
  {
    current_process = process;
    process->next = process;
    process->prev = process;
    return;
  }

  /* Insert the process after the current one. */
  process->next = current_process->next;
  process->prev = current_process;
  current_process->next = process;
  process->next->prev = process;

} /* insert_process () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Remove a given process from the process list.  If it is the current one, update the current process pointer to the next process.
 *
 * \param process The process to remove.
 */
void remove_process(process_s *process)
{

  /* Special case: This is the last process. */
  if (process->next == process)
  {
    current_process = NULL;
    process->next = NULL;
    process->prev = NULL;
    return;
  }

  /* If this process is the current one, advance to the next process. */
  if (process == current_process)
  {
    current_process = current_process->next;
  }

  /* Remove the process from its position in the list. */
  process->next->prev = process->prev;
  process->prev->next = process->next;
  process->next = NULL;
  process->prev = NULL;

} /* remove_process () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Determine whether it is time to switch to another process -- whether the quanta expired.
 */
void cpu_scheduler()
{

  /* Is it time for a context switch? */
  word_t cycles;
  if (quantum_expired())
  {

    /* Move to the next process in the list and jump into it with a whole new quantum. */
    current_process = current_process->next;
    cycles = SCHEDULER_QUANTUM;
  }
  else
  {

    /* Time is left on this quantum, so finish it (by requesting 0 new cycles for the next scheduling). */
    cycles = 0;
  }

  userspace_jump(current_process->epc, current_process->sp, current_process->upt, cycles);

} // cpu_scheduler ()
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Perform the NOOP syscall.
 */
void do_noop()
{

  DEBUG("NOOP requested");

  /* Advance the process PC so that it resumes after the ecall. */
  current_process->epc += 4;

} /* do_noop () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
void deallocate_pages(pte_t **upt) {
  for (int i = 0; i < MM_BLOCK_SIZE/sizeof(pte_t); i++){
    pte_t* lpt = (pte_t*)PAGE_BASE((address_t)upt[i]);
    if (lpt == NULL) {
      continue;
    }
    for (int j = 0; j < MM_BLOCK_SIZE/sizeof(pte_t); j++){
      if (lpt[j].physical_page != 0){
        mm_deallocate(lpt[j].physical_page);
      }
    }

  }
}

int getlength(char *filename)
{
  if (filename == NULL)
  {
    // We need to grab the number of entries in '/'
    return directory_inode->length / sizeof(directory_entry_s);
  }
  if (string_length(filename, MAX_FILENAME_LENGTH + 1) > MAX_FILENAME_LENGTH)
  {
    return -2;
  }

  block_number_t inode_block = search_directory(filename);
  if (inode_block == 0)
    return FS_NO_SUCH_FILE;

  /* Load the inode. */
  inode_s *inode = allocate(BYTES_PER_BLOCK);
  if (inode == NULL)
    return FS_OTHER_FAIL;
  if (bd_read_block(inode_block, (address_t)inode) < 0)
  {
    // ERROR
    deallocate(inode);
    return FS_OTHER_FAIL;
  }
  int length = inode->length;

  deallocate(inode);
  inode = NULL;

  print("File: ");
  print(filename);
  print("\nLength: ");
  print_dec(length);

  return length;
}
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Perform the EXIT syscall.  Terminate and remove this process, choosing another to become the current process.
 *
 * \param status The exiting status of the process.
 */
void do_exit(word_t status)
{

  print("[kernel:] EXIT pid ");
  print_dec(current_process->id);
  print(" with status ");
  print_dec(status);
  print("\n");

  /* Deallocate the process's main memory space. */
  deallocate_pages(current_process->upt);

  /* Remove the process from the process list and deallocate its object. */
  process_s *process = current_process;
  remove_process(process);
  deallocate(process);

} /* do_exit () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Perform the RUN syscall.  Create a new process, loading the executable image from a given ROM to initialize it.
 *
 * \param filename The filename of the executable image to load.
 * \return the new process ID if successful; <code>-1</code> if the ROM number is invalid, <code>-2</code> if process object
 *         allocation failed, or <code>-3</code> if main memory allocation failed.
 */
word_t do_run(char *filename){

  print("[kernel:] RUN ");
  // meow commented this out
  //__asm__ volatile ("ebreak");
  print(filename);
  print("\n");

  /* If this is not the initial process being created, advance the current process PC so that it resumes after the ecall. */
  if (current_process != NULL)
  {
    current_process->epc += 4;
  }


  // allocate a new page table for the process
  pte_t** upt = (pte_t**)mm_allocate();

  // copy the kernel's half (entries 0-511) so the kernel still works while this page table is active
  for (int i = 0; i < 512; i++) {
    upt[i] = kernel_upt[i];
  }

  /* Create a new process object. */
  process_s *process = allocate(sizeof(*process));
  if (process == NULL)
  {
    return RUN_ERROR_HEAP_ALLOC;
  }

  // use the filename to grab the size of the file.
  int file_length = getlength((char*)filename);
  if (file_length < 0)
  {
    deallocate(process);
    return RUN_ERROR_NO_FILE;
  }
  int num_pages = (file_length + BYTES_PER_PAGE - 1) / BYTES_PER_PAGE;

  // read the whole file into a temporary kernel buffer first.
  // (the block device copies with DMA, which only understands physical addresses -- kernel addresses are physical)
  word_t* temp = allocate(num_pages * BYTES_PER_PAGE);
  if (temp == NULL)
  {
    deallocate(process);
    return RUN_ERROR_HEAP_ALLOC;
  }
  int result = read_filename_to_buffer((address_t)temp, filename, file_length);
  if (result < 0)
  {
    deallocate(temp);
    deallocate(process);
    return RUN_ERROR_TOO_LARGE;
  }

  // copy each page of the file into its own frame, and map that frame at 0x80000000 + i pages
  for (int i = 0; i < num_pages; i++)
  {
    word_t* frame = (word_t*)mm_allocate();
    if (frame == NULL)
    {
      deallocate(temp);
      deallocate(process);
      return RUN_ERROR_MM_ALLOC;
    }
    for (int w = 0; w < WORDS_PER_PAGE; w++)
    {
      frame[w] = temp[i * WORDS_PER_PAGE + w];
    }
    map_page(upt, 0x80000000 + i * BYTES_PER_PAGE, (address_t)frame, PTE_SREAD | PTE_SWRITE | PTE_UREAD | PTE_UWRITE | PTE_UEXEC);
  }
  deallocate(temp);

  // give the process one stack page at the very top of memory.
  // (it must exist up front: on any interrupt, the CPU saves registers onto this stack)
  address_t stack_frame = mm_allocate();
  if (stack_frame == 0)
  {
    deallocate(process);
    return RUN_ERROR_MM_ALLOC;
  }
  map_page(upt, 0xFFFFF000, stack_frame, PTE_SREAD | PTE_SWRITE | PTE_UREAD | PTE_UWRITE);

  process->epc = 0x80000000;
  process->sp = 0xFFFFFFFC;
  process->id = next_process_ID++;
  process->upt = upt;
  string_copy(process->executable, filename, sizeof(process->executable));

  insert_process(process);

  return process->id;

} /* do_run () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Perform the PRINT syscall.  Print a given null-terminated string to the console.
 *
 * \param msg A pointer to a null-terminated string in the process's address space.
 * \return <code>0</code> if the message was successfully printed; <code>-1</code> otherwise (e.g., the string pointer was invalid.)
 */
word_t do_print(address_t msg){
  /* Make the printing happen. */
  print((char *)msg);
  print("\n");

  /* Advance the process PC so that it resumes after the ecall. */
  current_process->epc += 4;

  return 0;

} /* do_print () */
/* =============================================================================================================================== */

void do_invalid_address(word_t virtual_address){
// we get the virtual address from the eai CSR
// invalid process, exit and deallocate

  word_t upt_index = virtual_address >> 22;
  word_t lpt_index = (virtual_address>> 12) & 0x3FF; // would be the same as calling our BASE_PAGE function

  address_t upt_entry = (address_t)current_process->upt[upt_index];
  pte_t* lpt = (pte_t*)PAGE_BASE(upt_entry); // clean the pointer

  if (upt_entry != 0 && (lpt[lpt_index].physical_page != 0)) {
    // SOMETHING WRONG
    // call our function that deallocates all the pages in the page table
    deallocate_pages(current_process->upt);
    process_s *process = current_process;
    remove_process(process);
    deallocate(process);
    mm_deallocate((address_t)current_process->upt);
  } else {
    //allocate new page to that null page assignment, its just not mapped yet
    address_t physical_page = mm_allocate();
    if (physical_page == 0)
      return;
    map_page(current_process->upt, virtual_address, physical_page, PTE_UREAD | PTE_UWRITE | PTE_UEXEC);
  }
}

void getdir(filename_t *file_list_buffer)
{
  if (file_list_buffer == NULL)
    return;
  int num_entries = directory_inode->length / sizeof(directory_entry_s);
  for (int i = 0; i < num_entries; i++)
  {
    string_copy(file_list_buffer[i], directory_entries[i].filename, sizeof(filename_t));
  }
  current_process->epc += 4;
  print_array((char **)file_list_buffer, num_entries);
}

int read(char *filename, int offset, int length, void *buffer)
{
  /*
  Copy the whole file into a part of RAM, then read the requested range.
  - we need place in memory for the inode block, the whole file, and the buffer (given).
  */
  current_process->epc += 4;

  if (filename == NULL)
  {
    return FS_INVAL_NAME;
  }
  if (buffer == NULL)
  {
    return FS_INVAL_BUFFER;
  }


  if (string_length(filename, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH)
  {
    return FS_INVAL_NAME;
  }

  /* Lookup the filename to get the inode. */
  block_number_t inode_block = search_directory(filename);
  if (inode_block == 0)
    return FS_NO_SUCH_FILE;

  inode_s *inode = allocate(BYTES_PER_BLOCK);
  if (inode == NULL)
    return FS_OTHER_FAIL;

  if (bd_read_block(inode_block, (address_t)inode) < 0)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  int file_length = inode->length;
  if (offset < 0 || length < 0 || offset + length > file_length)
  {
    deallocate(inode);
    return FS_INVAL_RANGE;
  }

  int num_blocks = (file_length + BYTES_PER_BLOCK - 1) / BYTES_PER_BLOCK;

  // Grab a space in memory for the whole file, then read it into that space.
  address_t file_buffer = (address_t)allocate(num_blocks * BYTES_PER_BLOCK);
  if (file_buffer == 0)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }
  if (read_inode_to_buffer(file_buffer, inode, file_length) < 0)
  {
    deallocate((void *)file_buffer);
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  // Copy from offset to offset + length
  DMA_portal_ptr->src = file_buffer + offset;
  DMA_portal_ptr->dst = (address_t)buffer;
  DMA_portal_ptr->length = length;

  deallocate((void *)file_buffer);
  deallocate(inode);

  // return the amount of bytes read
  return length;
}

int write(char *filename, int offset, int length, void *buffer)
{
  current_process->epc += 4;

  if (filename == NULL)
  {
    return FS_INVAL_NAME;
  }
  if (buffer == NULL)
  {
    return FS_INVAL_BUFFER;
  }

  if (string_length(filename, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH)
  {
    return FS_INVAL_NAME;
  }

  /* Lookup the filename to get the inode. */
  block_number_t inode_block = search_directory(filename);
  if (inode_block == 0)
    return FS_NO_SUCH_FILE;

  inode_s *inode = allocate(BYTES_PER_BLOCK);
  if (inode == NULL)
    return FS_OTHER_FAIL;
  if (bd_read_block(inode_block, (address_t)inode) < 0)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  int file_length = inode->length;
  if (offset < 0 || length < 0)
  {
    deallocate(inode);
    return FS_INVAL_RANGE;
  }

  int num_blocks = (file_length + BYTES_PER_BLOCK - 1) / BYTES_PER_BLOCK; // need to round up

  // Now grab a spot in RAM for the whole file, then read it into that space.
  address_t file_buffer = (address_t)allocate(num_blocks * BYTES_PER_BLOCK);
  if (file_buffer == 0)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  if (read_inode_to_buffer(file_buffer, inode, file_length) < 0)
  {
    deallocate((void *)file_buffer);
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  // Handle whether we need to extend the file.
  if (length + offset > file_length)
  {
    int num_new_blocks = (offset + length + BYTES_PER_BLOCK - 1) / BYTES_PER_BLOCK - num_blocks;

    file_length = offset + length;
    inode->length = file_length;

    // we gotta check whether there are enough blocks available according to the bitmap

    block_number_t bitmap_block = superblock->bitmap_block;

    bitmap_entry_t *bitmap = allocate(BYTES_PER_BLOCK);
    if (bitmap == NULL)
    {
      deallocate(inode);
      return FS_OTHER_FAIL;
    }

    if (bd_read_block(bitmap_block, (address_t)bitmap) < 0)
    {
      deallocate(inode);
      deallocate(bitmap);
      return FS_OTHER_FAIL;
    }

    // try to allocate the needed blocks, add them to inode blocks
    for (int i = 0; i < num_new_blocks; i++)
    {
      int new_block = alloc_block(superblock, bitmap);
      if (new_block == 0)
      {
        deallocate(inode);
        deallocate(bitmap);
        return FS_OTHER_FAIL;
      }
      else
      {
        inode->blocks[num_blocks + i] = new_block; // we don't have the minus 1 cuz we want this to be a new index in the array
      }
    }
    // update the bitmap block on block device
    if (bd_write_block(bitmap_block, (address_t)bitmap) < 0)
    {
      deallocate(inode);
      deallocate(bitmap);
      return FS_OTHER_FAIL;
    }
    deallocate(bitmap);
    num_blocks = (file_length + BYTES_PER_BLOCK - 1) / BYTES_PER_BLOCK;
  }

  // Overwrite offset to offset + length
  DMA_portal_ptr->src = (address_t)buffer;
  DMA_portal_ptr->dst = file_buffer + offset;
  DMA_portal_ptr->length = length;

  // Now write to all the blocks in inode->blocks
  for (int i = 0; i < num_blocks; i++)
  {
    if (bd_write_block(inode->blocks[i], file_buffer + i * BYTES_PER_BLOCK) < 0)
    {
      deallocate((void *)file_buffer);
      deallocate(inode);
      return FS_OTHER_FAIL;
    }
  }
  // update the inode block on block device
  if (bd_write_block(inode_block, (address_t)inode) < 0)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  deallocate((void *)file_buffer);
  deallocate(inode);

  return length;
}

int create(char *filename)
{
  current_process->epc += 4;

  if (filename == NULL)
  {
    return FS_INVAL_NAME;
  }

  if (string_length(filename, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH)
  {
    return FS_INVAL_NAME;
  }

  block_number_t inode_block = search_directory(filename);
  if (inode_block != 0)
    return FS_NO_SUCH_FILE; /*file already exists, -2*/

  bitmap_entry_t *bitmap = allocate(BYTES_PER_BLOCK);
  if (bitmap == NULL)
    return FS_OTHER_FAIL;

  inode_s *inode = allocate(BYTES_PER_BLOCK);

  if (inode == NULL)
    return FS_OTHER_FAIL;

  inode->length = 0;
  inode->link_count = 1; /*
   inode->creation_time = get_time();
   inode->modified_time = get_time();
   inode->accessed_time = get_time(); */

  block_number_t bitmap_block = superblock->bitmap_block;

  if (bitmap == NULL)
  {
    deallocate(inode);
    return FS_OTHER_FAIL;
  }

  if (bd_read_block(bitmap_block, (address_t)bitmap) < 0)
  {
    deallocate(inode);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }

  // try to allocate the needed blocks, add them to inode blocks
  inode_block = alloc_block(superblock, bitmap);
  if (inode_block == 0)
  {
    deallocate(inode);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }

  // We make a small assumption that the blocks that hold the directory entries have enough space

  int num_entries = directory_inode->length / sizeof(directory_entry_s);
  directory_entry_s *entry = &directory_entries[num_entries];
  entry->inode_block = inode_block;
  string_copy(entry->filename, filename, MAX_FILENAME_LENGTH);

  directory_inode->length += sizeof(directory_entry_s);

  // update the inode block on block device
  if (bd_write_block(inode_block, (address_t)inode) < 0)
  {
    deallocate(inode);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }
  // update the bitmap block on block device
  if (bd_write_block(bitmap_block, (address_t)bitmap) < 0)
  {
    deallocate(inode);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }

  print("finished create!\n");
  if (search_directory(filename) == 0)
  {
    print("create failed");
    deallocate(inode);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }

  deallocate(inode);
  deallocate(bitmap);
  return 0;
}

int find_and_delete_dir_entry(char *filename)
{
  // Delete the directory entry and adjust length
  int num_entries = directory_inode->length / sizeof(directory_entry_s);

  for (int i = 0; i < num_entries; i++)
  {
    if (string_compare(directory_entries[i].filename, filename, MAX_FILENAME_LEN) == 0)
    {
      // Grab the last entry and move it to the current position
      // (Copy field-by-field: a whole-struct assignment makes the compiler emit a call to memcpy, which we don't have.)
      directory_entries[i].inode_block = directory_entries[num_entries - 1].inode_block;
      string_copy(directory_entries[i].filename, directory_entries[num_entries - 1].filename, MAX_FILENAME_LEN);
      directory_inode->length -= sizeof(directory_entry_s);
      return 0;
    }
  }
  return -1;
}

int delete(char *filename)
{
  current_process->epc += 4;
  if (filename == NULL || string_length(filename, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH)
  {
    return FS_INVAL_NAME;
  }
  block_number_t inode_block_to_delete = search_directory(filename);
  if (inode_block_to_delete == 0)
    return FS_NO_SUCH_FILE;

  inode_s *inode_to_delete = allocate(BYTES_PER_BLOCK);
  if (inode_to_delete == NULL)
    return FS_OTHER_FAIL;

  if (bd_read_block(inode_block_to_delete, (address_t)inode_to_delete) < 0)
  {
    deallocate(inode_to_delete);
    return FS_OTHER_FAIL;
  }

  bitmap_entry_t *bitmap = allocate(BYTES_PER_BLOCK);
  if (bitmap == NULL)
    return FS_OTHER_FAIL;

  block_number_t bitmap_block = superblock->bitmap_block;

  if (bitmap == NULL)
  {
    deallocate(inode_to_delete);
    return FS_OTHER_FAIL;
  }

  if (bd_read_block(bitmap_block, (address_t)bitmap) < 0)
  {
    deallocate(inode_to_delete);
    deallocate(bitmap);
    return FS_OTHER_FAIL;
  }

  // Free the blocks
  int num_blocks = (inode_to_delete->length + BYTES_PER_BLOCK - 1) / BYTES_PER_BLOCK;
  for (int i = 0; i < num_blocks; i++)
  {
    mark_free(bitmap, inode_to_delete->blocks[i]);
  }

  if (find_and_delete_dir_entry(filename) != 0)
  {
    return FS_OTHER_FAIL;
  }

  // Free the inode block
  mark_free(bitmap, inode_block_to_delete);

  return 0;
}

int rename(char *oldname, char *newname){
  current_process->epc += 4;
  if ((newname == NULL || string_length(newname, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH) || (oldname == NULL || string_length(oldname, MAX_FILENAME_LEN + 1) > MAX_FILENAME_LENGTH))
  {
    return FS_INVAL_NAME;
  }

  if (search_directory(oldname) == 0)
    return FS_NO_SUCH_FILE;

  if (search_directory(newname) != 0)
    return -3;

  int num_entries = directory_inode->length / sizeof(directory_entry_s);

  for (int i = 0; i < num_entries; i += 1)
  {
    directory_entry_s *current = &directory_entries[i];

    // If this is a match, return the current entry.
    if (current->inode_block != 0 && string_compare(current->filename, oldname, MAX_FILENAME_LEN) == 0)
    {
      string_copy(current->filename, newname, MAX_FILENAME_LENGTH);
    }
  }
  return 0;
}

/* =============================================================================================================================== */
/**
 * Carry out a syscall.  <b>Does not return.</b>
 *
 * \param code The requested syscall type
 * \param arg0 An additional argument; whether it is relevant depends upon which syscall is requested.
 * \param arg1 An additional argument; whether it is relevant depends upon which syscall is requested.
 * \param arg2 An additional argument; whether it is relevant depends upon which syscall is requested.
 * \param arg3 An additional argument; whether it is relevant depends upon which syscall is requested.
 * \param arg4 An additional argument; whether it is relevant depends upon which syscall is requested.
 */
void do_syscall(word_t code, word_t arg0, word_t arg1, word_t arg2, word_t arg3, word_t arg4){

  /* Copy the preserved epc & sp into the process's info. */
  current_process->epc = preserved_epc;
  current_process->sp = preserved_sp;

  /* Dispatch on the requested system call by code. */
  bool has_return_value = false;
  word_t result = 0;
  if (code == SYSCALL_NOOP)
  {

    do_noop();
  }
  else if (code == SYSCALL_EXIT)
  {

    do_exit(arg0);
    /* Special case: If the last process just exited, halt the kernel. */
    if (current_process == NULL)
    {
      print("[kernel:] All processes terminated\n");
      halt_kernel();
    }
  }
  else if (code == SYSCALL_RUN)
  {

    has_return_value = true;
    result = do_run((char *)arg0);
  }
  else if (code == SYSCALL_PRINT)
  {

    has_return_value = true;
    result = do_print((address_t)arg0);
  }
  else if (code == SYSCALL_GETLENGTH)
  {

    has_return_value = true;
    result = getlength((char *)arg0);
    current_process->epc += 4;
  }
  else if (code == SYSCALL_GETDIR)
  {
    getdir((filename_t *)arg0);
  }
  else if (code == SYSCALL_READ)
  {
    has_return_value = true;
    result = read((char *)arg0, (int)arg1, (int)arg2, (void *)arg3);
  }
  else if (code == SYSCALL_WRITE)
  {
    has_return_value = true;
    result = write((char *)arg0, (int)arg1, (int)arg2, (void *)arg3);
  }
  else if (code == SYSCALL_CREATE)
  {
    has_return_value = true;
    result = create((char *)arg0);
  }
  else if (code == SYSCALL_DELETE)
  {
    has_return_value = true;
    result = delete((char *)arg0);
  }
  else if (code == SYSCALL_RENAME)
  {
    has_return_value = true;
    result = rename((char *)arg0, (char *)arg1);
  }
  else
  {
    result = SYSCALL_INVALID_CODE;
  }

  /* If there is a return value, copy it into the current process's preserved a0 register space on its stack. */
  if (has_return_value)
  {
    word_t *preserved_a0 = (word_t *)(current_process->sp + PRESERVED_A0_OFFSET);
    *preserved_a0 = result;
  }

  /* Schedule a process. */
  cpu_scheduler();

} /* do_syscall () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
/**
 * Process a clock alarm interrupt with a context switch.  <b>Does not return.</b>
 */
void do_alarm(word_t code, word_t arg0)
{

  /* Copy the preserved epc & sp into the process's info. */
  current_process->epc = preserved_epc;
  current_process->sp = preserved_sp;

  /* The scheduler will determine what process to run and then run it. */
  cpu_scheduler();

} /* do_alarm () */
/* =============================================================================================================================== */

/* =============================================================================================================================== */
#define FS_METADATA_SUPERBLOCK 0
#define FS_METADATA_DIRINODE 1
#define FS_METADATA_DIRFILE 2
/**
 * Initialize the file system by preloading the superblock and directory.
 */
void fs_init()
{

  /* This should only be called once, so if it's called a second time, issue a warning. */
  static block_t *fs_metadata_blocks = NULL;
  if (fs_metadata_blocks != NULL)
  {
    print("[kernel:] WARNING: fs_init() unexpectedly re-called\n");
    return;
  }

  /* Each piece gets its own page frame (frames are only 4 KB and are not next to each other). */
  fs_metadata_blocks = (block_t *)mm_allocate();
  superblock        = (superblock_s *)fs_metadata_blocks;
  directory_inode   = (inode_s *)mm_allocate();
  directory_entries = (directory_entry_s *)mm_allocate();
  if (superblock == NULL || directory_inode == NULL || directory_entries == NULL)
  {
    print("[kernel:] Failed allocation for file system metadata\n");
    halt_kernel();
  }

  /* Read the superblock. */
  if (bd_read_block(SUPERBLOCK_BLOCK, (address_t)superblock) < 0)
  {
    print("[kernel:] Failed to read superblock\n");
    halt_kernel();
  }

  /* Read the directory inode. */
  if (bd_read_block(superblock->directory_block, (address_t)directory_inode) < 0)
  {
    print("[kernel:] Failed to read directory inode\n");
    halt_kernel();
  }

  /* Read the directory file itself. */
  if (read_inode_to_buffer((address_t)directory_entries, directory_inode, BYTES_PER_PAGE) < 0)
  {
    print("[kernel:] Failed to read directory file\n");
    halt_kernel();
  }

} /* fs_init () */
/* =============================================================================================================================== */

void init_vm(){
  // create the kernel page table, whose pointer will live in the static
  address_t physical_page = mm_allocate();

  kernel_upt = (pte_t **)physical_page;

  // now iterate from 0x1000 to the final page of the last device in the device table, mapping each page to itself with the same permissions
  // we can get the final page of the last device by looking at the device table, which is an array of device_t structs, and getting the last element's end address

  address_t highest_limit = 0;
  for (dt_entry_s *entry = (dt_entry_s *)DT_BASE; entry->type != DT_NONE_TYPE; entry++)
  {
    if (entry->limit > highest_limit)
    {
      highest_limit = entry->limit;
    }
  }

  for (address_t addr = 0x1000; addr < highest_limit; addr += MM_BLOCK_SIZE)
  {
    map_page(kernel_upt, addr, addr, PTE_SREAD | PTE_SWRITE | PTE_SEXEC);
  }

  // Now we set the appropriate CSRs (via a stub function) to point to the kernel page table and enable paging.
  set_kernel_page_table(kernel_upt);
}

/* =============================================================================================================================== */
/**
 * Run the initial user program (`init`).
 */
void run_init(){

  /* Prepare the file system. */
  fs_init();

  /* Call the RUN syscall handler to perform the actual loading and execution of init. */
  int result = do_run(INIT_FILENAME);
  if (result < 0)
  {
    if (result == RUN_ERROR_NO_FILE)
    {
      print("[kernel:] No init.vmx found\n");
    }
    else
    {
      print("[kernel:] Failed to run init\n");
    }
    halt_kernel();
  }

  /* Schedule a process -- this process. */
  cpu_scheduler();

} /* run_init () */
/* =============================================================================================================================== */
