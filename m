Subject: RFC: allocating 1394 bus address regions
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1055806128.6044.6567.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 16:29:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

This is an idea that has been bouncing around in my mind for a while and
I'd like to get other people's thoughts on it.

IEEE 1212 only defines a 1K region for Config ROM entries.  It is
possible for a node to include so much information in its Config ROM
that it would exceed this 1K size.  IEEE 1212, however, allows leaves
and directories to be "located at unallocated addresses within units
space."  The amount of space needed outside the predefined 1K region is
variable depending on what is put in there.

What I propose is a method of allocating address ranges in the 1394
address space that allow for the following types of allocations:

- Fixed addresses (example: FCP registers, CSR architecture registers,
bus dependent registers, etc.)

- Dynamic allocations in a designated space (designated space is one of
"Memory", "Private", or "Register").  (Note that registers with side
effects are allowed in the "Memory space" per IEEE 1212-2001.)

Drivers like eth1394 that don't care what address range it gets could
use the dynamic allocation.  Config ROM directories and leaves outside
the 1K region can be allocated in this manner as well.  Actually, the
amount required by all directories and leaves outside the 1k Confg ROM
space would be computed first and the whole thing would be allocated as
one contiguous chunk.

I haven't thought through the details too much yet, but I was thinking
that a simple linked list would work for keeping track of allocated
regions.  I expect that allocations would be made when drivers are
loaded and deallocations would occur when drivers are unloaded.  This
shouldn't put too much of a burden on a link list system.

Does anyone else think this is worth pursuing or should I just reserve
an arbitrary chunk of the register space and hope that that'll be
enough?

Alternate ideas, suggestions, comments, and questions are appreciated.

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




