From: Unrau Alexander <unrau@papillon.ru>
Subject: Raw1394 big ARM blocks, ioctl and mmap access to it
Message-Id: <20030403183339.39445571.unrau@papillon.ru>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  3 04:36:10 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Im write some features for raw1394/libraw1394:

1. Add ioctl calls for reid/write ARM blocks to/from
   user address space. It allow read/write ARM blocks
   at any time, and use notifycation without copying
   data on every packet. 
2. Change kmalloc-ed method for allocation AMR memory
   on vmalloc-ed method. It allow allocate large ARM
   blocks. (>128kB on x86 PC).
3. Add ioctl calls for ARM block memory map/unmap
   to user space. ( sdandard call mmap() already used
   for isochronous transfer :( )

If anybody interest it I can release patch.

But I have some question:

1. Changing kmalloc() to vmalloc() for AMR blocks
   need optional or always?
   For first way I can add arm_code ARM_LARGE_BUF 
   to already exists ARM_READ, ARM_WRITE, ARM_LOCK.

2. For mmap-ing ARM memory I use do_mmap() call in ioctl
   function handler, previously change pointer to
   file_operations structure (file->f_op)
   on my static struct with overloaded mmap handler.
   After do_mmap() I change it pointer back.
   It method is not very beautiful, but I can`t do it
   another way because file->f_op->mmap already used.
   Who knows another more flexible ways for solutions
   of this problem?



--
Unrau Alexander
Papillon Systems
ICQ#66740044



