From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: arm_register() problem with big memory areas
Message-ID: <11547.1053935112@www65.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 26 00:46:05 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, weihs@ict.tuwien.ac.at, christian.toegle@gmx.at

Hi, 
 
I'm currently successfully using the address range mapping features of the
ieee1394 drivers. 
But now I found a problem: I need to register a big (approx. 250k) memory
block for reading: 
 
raw1394_arm_register(handle, addr, 234456, 0, MY_TAG, RAW1394_ARM_READ, 
RAW1394_ARM_READ, 0); 
 
This call always fails. The reason is here in
linux/drivers/ieee1394/raw1394.c, arm_register(): 
 
   /* allocation of addr_space_buffer */ 
   addr->addr_space_buffer = (u8*)kmalloc(req->req.length,SLAB_KERNEL); 
   if (!(addr->addr_space_buffer)) { 
      kfree(addr); 
      req->req.length = 0; 
      return (-ENOMEM); 
   } 
 
The kmalloc() call fails. Unfortunately I'm no kernel hacker (at least until
now), but the kmalloc man page 
says something about a maximum size of 128k, so this seems to be the
problem. 
What has to be done to fix this problem ? 
In my first stupid attempt I simply replaced the kmalloc() call with a
vmalloc() call, then libraw1394 crashed. 
 
Any help is very appreciated. 
 
Thanks 
Alex 
 
 
 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




