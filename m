Message-ID: <483EFD22.6090704@s5r6.in-berlin.de>
Date: Thu, 29 May 2008 20:59:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [rfc] shuffle driver source files around
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

How about we reorganize the source files to make it clearer what's 
where?  Small version:

   fw-card.c
+ fw-card.h	(move fw-card.c's interfaces from fw-transaction.h)
   fw-cdev.c
   fw-device.c
   fw-device.h
   fw-iso.c
+ fw-iso.h	(move fw-iso.c's interfaces from fw-transaction.h)
   fw-ohci.c
- fw-ohci.h	(fold into fw-ohci.c)
   fw-sbp2.c
   fw-topology.c
   fw-topology.h
   fw-transaction.c
   fw-transaction.h

Big version:  Replace existing files by

   core-card.c
   core-card.h
   core-cdev.c
   core-device.c
   core-device.h
   core-iso.c
   core-iso.h
   core-topology.c
   core-topology.h
   core-transaction.c
   core-transaction.h
   ohci.c
   sbp2.c

The kernel object files would still be called firewire-core.ko, 
firewire-ohci.ko, firewire-sbp2.ko.

How to do that:  To minimize the impact, I would do that not before 
Jay's current development went in.  If the big version is preferred, I 
would do it in two commits or so in order to avoid changes in files 
which are being renamed.  This makes it easiest for git to follow the 
history of pieces of code across file renames.  (I hear though that git 
copes with minimal changes in renamed files too.)  AFAICS it should be 
easy even for maintainers of backports to follow these changes.  Cost: 
Near zero if well timed.

Benefits:  It's more predictable where to find definitions.  Newbies 
will immediately see how to hack the drivers.  And this shuffling will 
fool the public into thinking that we are super busy developing around 
here.  ;-)
-- 
Stefan Richter
-=====-==--- -=-= ===-=
http://arcgraph.de/sr/



