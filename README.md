# Project 4: Paged Virtual Memory

## Marci, Aiden, Ailís

## Building

Run all commands from the project root. Build `fstool` with the `sys2` environment **off** (otherwise it fails to link). Everything else needs `sys2` **on**.

    $ micromamba deactivate
    $ (cd fstool && make)
    $ micromamba activate sys2
    (sys2) $ (cd bios && make)
    (sys2) $ (cd kernel && make)
    (sys2) $ (cd programs && make)

`programs/` reports an assembly error for `syscall-test-prog.vmx`. That program is not used.

## Running the test

    (sys2) $ ./test.sh init
    (sys2) $ ./fstool/make-block-device.sh bd 32
    (sys2) $ ./fstool/fstool format bd
    (sys2) $ ./fstool/fstool cpin bd kernel/kernel-image.vmx kernel.vmx
    (sys2) $ ./fstool/fstool cpin bd programs/init-prog.vmx init.vmx
    (sys2) $ ./fstool/fstool list bd
    (sys2) $ f-simulate -b bd bios/bios-rom.vmx

At the simulator prompt, enter `set interface smart` and then `step 10000` a few times until the console shows `Halting...`, then `show console text`, then `exit`.

### What you should see

    [kernel:] Initializing trap table...done.
    [kernel:] RUN init.vmx
    [debug: ] allocate(84) -> 0x0000fe34
    [debug: ] allocate(4096) -> 0x0000fe94
    [debug: ] deallocate(0x0000fe94) [size = 4096]
    File: init.vmx
    Length: 2316
    [debug: ] allocate(4096) -> 0x0000fe94
    [debug: ] allocate(4096) -> 0x00010ea0
    [debug: ] deallocate(0x00010ea0) [size = 4096]
    [debug: ] deallocate(0x0000fe94) [size = 4096]
    [init:  ] Running ROM #4
    [kernel:] RUN [kernel:] Default handler called.
    [kernel:] Halting...

### Demonstrated by outcome:

#### Paging is on and the kernel survives the switch
`init_vm()` runs between the trap-table message and `RUN`. Everything printed after it (allocations, file-system reads, console output) happens with virtual addressing enabled, through the identity-mapped kernel half.
#### The file system works under paging
 The kernel finds `init.vmx` in the directory, reads its inode (`Length: 2316`), and reads the whole file into a kernel buffer. The block device's DMA uses the identity-mapped physical addresses.
#### The process runs in its own virtual address space
The image is copied into a frame mapped at `0x80000000` and the process is entered in user mode with its own UPT in `pt`. `[init:  ] Running ROM #4` is printed by the user program through the PRINT syscall. That means user code is executing at `0x80000000`, its stack at `0xFFFFF000` works (the CPU saves registers there on the `ecall`), and the kernel can read the message string at its user virtual address through the process's page table.
#### The halt is expected, and it shows that page 0 is unmapped
 `programs/init.c` is still our Project 2 init, which calls `run(4)` with a ROM number instead of a filename. The kernel treats `4` as a string pointer and reads address `0x4`. Page 0 is deliberately unmapped, so that access raises INVALID_ADDRESS. The default handler halts the system.

## Known issues

#### `init` still uses ROM numbers.
 `programs/init.c` should call `run()` with filenames (for example `"fib.vmx"`), and each of those programs would need to be copied onto the device.
#### Carried over from Project 3:
file-system changes (`create`, `write`, `rename`, `delete`) update only the kernel's in-memory directory and bitmap and are not written back to the block device. `delete` does not write the bitmap back.
