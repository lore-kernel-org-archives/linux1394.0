From: Volker Augustin <v.augustin@web.de>
Subject: External Firewire drive not mountable using submount
MIME-Version: 1.0
Message-Id: <200412201110.26935.v.augustin@web.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 02:10:01 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello everyone,

I recently bought an external usb/firewire drive. While it works fine using 
USB it doesn't using firewire.

When I connect it using firewire, "fdisk -l" first only lists my internal 
harddrive. Eventually - after several trials - it lists the partitions on the 
external drive as well. However, then hotplugging kind of kicks in and after 
that I see the partitions listed in /media/ but then "fdisk -l" tells me that 
the partition table is not valid.
I once managed to manually mount the partitions right after they had been 
listed and before submount picked them up. I could then at least see the 
files on the partition so that seemed o.k.

Some people have suggested to disable hotplugging but since this will do 
nothing to fix the issue I would like to offer my full support to debug this 
issue. So, if anyone can tell me what debug information is required or what I 
should try to get decent debug information I'll be happy to help in 
debugging.

Kind regards,
Volker Augustin



