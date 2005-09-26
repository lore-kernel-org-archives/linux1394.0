From: Olaf Hering <olh@suse.de>
Subject: rmmod ohci1394 hangs in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE
Message-ID: <20050926154924.GA2389@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 26 08:58:37 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I can not rmmod ohci1394 reliable on my powerbook pismo. It locks up the
machine. Adding some traces shows that it dies in the first
free_dma_rcv_ctx call in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE in
ohci1394_pci_remove.
Sometimes I can rmmod twice, sometimes it happens right after the first
rmmod. I'm using nfsroot, 2.6.13 with a minimal config.

#!/bin/bash
mount -vt proc
/sbin/modprobe -v ohci1394
while /sbin/rmmod -v ohci1394 ; do /sbin/modprobe -v ohci1394 ; done

-- 
short story of a lazy sysadmin:
 alias appserv=wotan



