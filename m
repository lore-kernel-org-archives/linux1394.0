From: Unrau Alexander <unrau@papillon.ru>
Subject: Large buffer for ARM in raw1394
Message-Id: <20030227204314.3ddb491b.unrau@papillon.ru>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 07:40:04 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Im need transfer ~20MBytes/sec from 1394 bus device to Linux-PC
with asynchronous write block transactions.

Im was tried allocate large (several megabytes) block ARM memory.
Fill if from 1394 bus device, and get recieved data
in libraw based application.


In raw1394.c used kmalloc()/kfree() for allocate/free ARM
memory block. Function kmalloc() allow not allocate memory
less 128K.

Im propose use vmalloc()/vfree(), lock each memory page and
optional mmap buffer to user address space.

Who knows another ways of solutions of this problem?


-- 

Unrau Alexander
Papillon Systems
ICQ#66740044



