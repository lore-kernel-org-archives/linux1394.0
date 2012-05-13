Date: Sun, 13 May 2012 22:13:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 43244] New: firewire_ohci prevents boot
Message-ID: <20120513221357.7574ae79@stein>
In-Reply-To: <bug-43244-4803@https.bugzilla.kernel.org/>
References: <bug-43244-4803@https.bugzilla.kernel.org/>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Rob Allen <ra-kernel@hotmail.co.uk>
Cc: bugzilla-daemon@bugzilla.kernel.org

Rob,

thanks for the report.  Here is the full quote for the list to know. 
Some comments at the end.

On May 13 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43244
> 
>            Summary: firewire_ohci prevents boot
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 3.1.0-rc3
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: high
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: ra-kernel@hotmail.co.uk
>         Regression: Yes
> 
> 
> Created an attachment (id=73282)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=73282)
> lspci -vvv
> 
> After upgrading to a 3.2 series kernel (from 3.0 series), my laptop failed to
> boot. Retrying with nomodeset, the final message is:
> 
> firewire_ohci: Failed to set Link Power Status
> 
> Afterwards, the machine is completely dead (ignoring Magic SysRq), requiring
> holding the power button to get anywhere.
> 
> Blacklisting firewire_ohci allows the kernel to boot okay.
> 
> Having experimented with Ubuntu's mainline kernel builds, it seem to have been
> introduced between 3.1.0-rc2 (working) and 3.1.0-rc3.
> 

On May 13 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43244
> 
> 
> 
> 
> 
> --- Comment #1 from Rob Allen <ra-kernel@hotmail.co.uk>  2012-05-13 19:30:19 ---
> Created an attachment (id=73283)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=73283)
> dmesg (filtered) from 3.0 series kernel
> 
> This is the dmesg output that firewire_ohci used to produce (under 3.0 series).
> 

The controller is according to the attachment:
0a:09.0 CardBus bridge: O2 Micro, Inc. OZ711MP1/MS1 MemoryCardBus Controller (rev 21)
0a:09.1 CardBus bridge: O2 Micro, Inc. OZ711MP1/MS1 MemoryCardBus Controller (rev 21)
0a:09.4 FireWire (IEEE 1394): O2 Micro, Inc. Firewire (IEEE 1394) (rev 02) (prog-if 10 [OHCI])
	Subsystem: Acer Incorporated [ALI] Device 0092

$ git shortlog v3.1-rc2..v3.1-rc3 drivers/firewire/
Linus Torvalds (2):
      Merge branch 'fixes' of git://git.kernel.org/.../ieee1394/linux1394-2.6
      Merge branch 'fixes' of git://git.kernel.org/.../ieee1394/linux1394-2.6

Stefan Richter (3):
      firewire: cdev: fix 32 bit userland on 64 bit kernel compat corner cases
      firewire: ohci: fix DMA unmapping in an error path
      firewire: core: handle ack_busy when fetching the Config ROM

None of that code is in the path that is taken up to and after "failed to
set Link Power Status".  Hence the bug was most certainly not introduced
by these but
  - either outside v3.1-rc2..v3.1-rc3, and the bisection went wrong
    due to a false negative,
  - or inside v3.1-rc2..v3.1-rc3 but due to some changes to the kernel
    or to the kernel configuration that are not directly related to
    firewire.

After "failed to set Link Power Status", firewire-ohci just frees memory
which it allocated up to that.  Could be that we have a mistake there but
I doubt it.

Not sure how to proceed from here on.

PS:
I am Cc'ing bugzilla-daemon@bugzilla.kernel.org but I suspect that
commenting by mail does not work anymore at bugzilla.kernel.org.  Let's see.

For future reference:  Do not /report/ kernel bugs at the kernel bug tracker.
It is not for bug reporting.  It is for bug /tracking/, and pretty bad even
at that.  Report kernel bugs at the kernel mailing lists.  Almost all of them
are open for postings without prior subscription.
-- 
Stefan Richter
-=====-===-- -=-= -==-=
http://arcgraph.de/sr/



