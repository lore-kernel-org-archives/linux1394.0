Message-ID: <4C14F345.1030404@s5r6.in-berlin.de>
Date: Sun, 13 Jun 2010 17:03:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-cdev extensions: multi-channel reception
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Hi all,

last December Jay posted a patch which added multi-channel reception
mode to firewire-ohci and exposed it as an option in the
<linux/firewire-cdev.h> interface:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13637
http://user.in-berlin.de/~s5r6/linux1394/work-in-progress/rfc-firewire-add-support-for-buffer-fill-and-multichannel-receive-iso-modes.patch

(Note, multi-channel reception := packets from multiple channels are
received by a single DMA context and all put into the same buffer.  This
is not about mere listening to multiple channels which presently works
with 1:1:1 relationship of channel, DMA context, and buffer.)

The patch also necessarily added buffer-fill reception mode to
firewire-ohci, as multi-channel reception is only possible in
buffer-fill mode.  It furthermore exposed buffer-fill mode as yet
another new option to firewire-cdev clients.

The patch didn't go further than that because it somewhat collided with
dual-buffer mode removal at that time, but more importantly because I
was and still am very suspicious of feature creep or possible bloat.  At
That time it was not apparent that anybody would actually want to use
multi-channel reception.

1.) Should we add multi-channel reception now?

On #linux1394, there was somebody just these days who told that he had a
peer-to-peer style application in which multiple nodes are both talkers
and listeners, and he started with multi-channel reception and the old
driver stack.  Now he switched to single-channel reception and the new
stack (still via libraw1394), but I did not fully understand if he only
switched to single-channel in order to be able to use the new stack or
whether there were other reasons.

2.) If we add that, should we also expose single-channel buffer-fill as
an option?

As in December, I do not see any reason to do the latter (except for
"because we can").  While buffer-fill has the potential advantage of
placing all packets gapless into the buffer, this advantage does not
exist from the application layer POV:  Between the packets, there are still
  - the CIP headers in case of IEC 61883 streams,
  - the IEEE 1394 iso packet headers and OHCI iso packet trailers.
The hardware could be programmed to omit the 1394 headers and OHCI
trailers, but at least Jay's patch from December doesn't do so and it is
also not possible to omit them if the application needs to know one or
more of tag, sy, or reception timestamp.  If we expand on Jay's
implementation in order to add single-channel buffer-fill
without-headers-and-trailers mode, then we need to have a special case
of fw_cdev_event_iso_interrupt semantics.

Please advise,
-- 
Stefan Richter
-=====-==-=- -==- -==-=
http://arcgraph.de/sr/



