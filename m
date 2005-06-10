Subject: Re: SBP-2 target implementation
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <42A93C15.8040804@s5r6.in-berlin.de>
References: <5b45756a0506091219539cb86b@mail.gmail.com>
	 <1118369002.11650.5.camel@localhost.localdomain>
	 <42A93C15.8040804@s5r6.in-berlin.de>
Message-Id: <1118449542.11646.16.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 10 17:29:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, 2005-06-10 at 09:07 +0200, Stefan Richter wrote:
> Steve Kinneberg wrote:
> > On Thu, 2005-06-09 at 22:19 +0300, Hani Mustafa wrote:
> >>2) _If_ we are going to go for run-time configuration then
> >>config_roms.c need to be made more dynamic (since I'm currently using
> >>a static declaration like ip1394).
> > 
> > A while ago I coded up an addition to raw1394 that allows userspace
> > programs to add entries to the ConfigROM as well as remove/modify the
> > entries that the application added.  The kernel side should already be
> > in place.  I don't know if libraw1394 has been updated to include the
> > new API or not.
> 
> The current libraw1394 can get the ROM image and exchange it by a new image.

That's the old API.  I created a new one to work with the new dynamic
ConfigROM capability that was added to the 2.6 kernels.

> 
> As far as I understood, the ieee1394 driver of Linux 2.6 contains and 
> exposes all functions that are necessary to add single ROM entries from 
> kernelspace during runtime. I think the ip1394 entry is already added in 
> this manner; it just happens that this is already done when ieee1394 is 
> loaded instead of when eth1394 is loaded AFAIU.

Digging back in my memory, I recall sending the patch to libraw1394 to
this list a couple years ago, but I didn't push it very hard back then
because someone was concerned about it's incompatibility with the old
API.  The old API for changing the ConfigROM should still be there, but
it is very dangerous to use (always has been) in that it can only
replace the entire ConfigROM image.  Any application that uses that API
must be very careful to not screw things up.  The new API integrates
very nicely with teh dynamic ConfigROM work that I did and is now part
of the 2.6 kernels.  In fact, files csr1212.[ch] from the kernel were
intended to be included in libraw1394 at some point as the new API makes
use of them, and they provide handy functions for building ConfigROM
valid entries.  The new API also prevents userspace applications from
corrupting parts of the ConfigROM they did not create, not to mention
that if the application crashes, its ConfigROM entries will
automatically be cleaned up.






