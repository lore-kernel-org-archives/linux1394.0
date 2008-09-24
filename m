Message-ID: <48DA8DD5.7000106@s5r6.in-berlin.de>
Date: Wed, 24 Sep 2008 20:58:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: preparation for mainline updates after 2.6.27
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

David, Jay,

how is the state of affairs?  Would it make sense to prepare
   - exposure of OHCI timestamps,
   - iso resource alloc/realloc/dealloc ioctls,
   - broadcast request ioctl,
   - ABI version increment to 2 (necessary because of the timestamps)
for the post 2.6.27/ pre 2.6.28-rc1 mainline merge window?  Or are there 
more issues open, like the recently discussed payload compaction 
trouble, which should be addressed in the ABI preferably before a 
version bump?

(If the package is OK, will we be able to do it in time?  I would like 
to lend a hand as much as possible, but I've got virtually no spare time 
at the moment and still also want to get the firedtv DVB driver 
merge-ready before 2.6.28-rc1.)

How about the allocation and deallocatoin of multiple IR/IT contexts per 
file opener?  The later this feature is implemented, the less 
interesting it becomes.  Jay, if you could send what you got at the 
moment still during this week (to the list or to me), I would try to set 
a few hours for this and your other patches aside at this weekend or 
early next week.

Thanks,
-- 
Stefan Richter
-=====-==--- =--= ==---
http://arcgraph.de/sr/



