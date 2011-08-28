Date: Sun, 28 Aug 2011 11:19:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Unstable connection using JMicron controller
Message-ID: <20110828111954.6661f012@stein>
In-Reply-To: <CAKjFQhuFpN4sjgce-ANtGtLO9MXANJE5w2J7tscJg0QSTodtcw@mail.gmail.com>
References: <CAKjFQhuFpN4sjgce-ANtGtLO9MXANJE5w2J7tscJg0QSTodtcw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chase Douglas <chasedouglas@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 27 Chase Douglas wrote:
> I am trying to use a PACE RNG-110 cable receiver for MythTV using a
> JMicron firewire card [1]. Unfortunately, whenever I try to use the
> firewire card through MythTV it usually freezes, causing me to rmmod
> firewire-ohci. Sometimes the rmmod deadlocks, requiring me to reboot.

This is all normal and expected with JMicron controllers.  These
controller hangs happen less frequently if isochronous and asynchronous
traffic are not mixed, but they ultimately cannot be avoided.  The solution
is to use a real FireWire controller instead.  MS Windows users experience
similar issues with JMicron controllers, by the way.

rmmod or modprobe -r being stuck is because fw_core_remove_card() sleeps
until all references to the fw_card instance are given up by upper layers.
If the controller malfunctions, references may be around forever under
some circumstances.  fw_core_remove_card() should be rewritten to continue
with card shutdown, only keeping the fw_card structure in memory if there
are still references.  Then, firewire-ohci can be unloaded, though usually
not firewire-core.  This requires that (a) struct fw_card deallocation is
done in firewire-core instead of firewire-ohci, (b) fw_core_remove_card
cancels all card work items, (c) we come up with a workable scheme to shut
down isochronous I/O contexts.

> I have tested Ubuntu 10.10 and 11.04 kernels (2.6.35 and 2.6.38
> -stable series) and the mainline kernel as of today. Normally nothing
> is output in the syslog when the bug occurs, but using the mainline
> kernel I got the following:
> 
> firewire_ohci: DMA context IR0 has stopped, error code:
> evt_descriptor_read

Interesting.  I don't remember anybody to have reported a log message when
a JMicron controller locked up or to have seen it myself with my JMB381.
This message was added only recently though, in kernel 2.6.39, and I may
have not paid close attention to how my JMB381 misbehaves in detail (gets
old very fast, and I have a bunch of other controllers which I use much
more often than the JMicron one).  ContextControl.eventCode =
evt_descriptor_read means "An unrecoverable error occurred while the Host
Controller was reading a descriptor block."
(https://ieee1394.wiki.kernel.org/index.php/Specifications#1394_Open_Host_Controller_Interface_Specification)

Perhaps we can come up with some kind of watchdog that performs a software
reset of JMB38x when there is reason to believe that it has locked up
again.  E.g., periodically read ContextControl of the asynchronous DMAs
and of the currently used isochronous DMAs, and act on any unrecoverable
error.  I don't know though whether a lockup will always be accompanied by
an error value in ContextControl.eventCode.
-- 
Stefan Richter
-=====-==-== =--- ===--
http://arcgraph.de/sr/



