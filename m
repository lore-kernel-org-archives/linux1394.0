Message-ID: <4B34A423.8050809@s5r6.in-berlin.de>
Date: Fri, 25 Dec 2009 12:38:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FireWire drivers changes in Linux 2.6.32
References: <4B0196FD.9040402@s5r6.in-berlin.de>	<4B181794.4050004@s5r6.in-berlin.de>	<b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>	<200912032211.24758.arnold@arnoldarts.de>	<tkrat.5e552b87076c5bf8@s5r6.in-berlin.de>
	<01AB7F602E663F4B8BD19FAC@[10.170.7.6]>
In-Reply-To: <01AB7F602E663F4B8BD19FAC@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote on 2009-12-03:
> --On Thursday, December 03, 2009 10:48 PM +0100 Stefan Richter 
> <stefanr@s5r6.in-berlin.de> wrote:
> 
>> 1.  Controller support:
> 
> Is there a list of tested controllers anywhere? It would be great if it 
> listed known issues with them.
> 
> In particular, has this host controller been tested?
> 
> Texas Instruments XIO2213B x1 PCIe to 1394b OHCI Host Controller
> <http://focus.ti.com/docs/prod/folders/print/xio2213b.html>
> 
> I'm designing an embedded system to use it so I'm interested in any gotchas.

I don't know about XIO2213B in particular, but several TI controllers,
at least TSB82AA2 and TSB43AB22(A), require a workaround for bus
generation updates which was implemented in firewire-ohci a while ago.
It is unconditionally active for all TI controllers:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=d34316a4bdcd4fef050da584401c7f4ed22482f2

TI TSB43AB22(A) but apparently no other TI controller has a bug in
dual-buffer isochronous reception if descriptors are located at physical
addresses starting at 1<<31, for which one of two possible workarounds
is implemented:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=95984f62c9b0bf6d89ef4f514b1afe73623481de

The older ohci1394 driver does not require either workaround because (a)
it is sloppier WRT bus generation updates, (b) it does not use
dual-buffer IR DMA.

Other known issues with controllers are:

  - ALi M52xx (e.g. M5271) works with ohci1394 but does not work with
firewire-ohci.  After the first and successful self ID complete event,
AR response DMA and self ID receive DMA are dead for no apparent reason.
http://bugzilla.kernel.org/show_bug.cgi?id=10935

  - Apple UniNorth v1 built-in controller probably works with ohci1394
which contains some quirk handling.  These workarounds were copied into
firewire-ohci
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=11bf20ad028880a56689f086bfbabfd88b2af38b
and I tested this with a PowerBook Titanium whose PHY is defective.
Therefore my testing was limited to controller initialization and the
first selfID complete event.  It appears though that firewire-ohci's
workarounds are incomplete or broken.  This is very old and now rather
rare onboard hardware and therefoe unlikely to be fixed:
https://bugzilla.redhat.com/show_bug.cgi?id=228073

  - Current JMicron PCIe FireWire controllers are highly unreliable with
isochronous I/O and somewhat unreliable in asynchronous usage or bus
reset handling.  All their DMA functions will simply stop at some random
point; in case of isochronous I/O this happens quite frequently and
early during I/O.  This issue exists with ohci1394, video1394, and
firewire-ohci.  It seems unlikely that a workaround is possible if you
do not count module reloading or reboot as workaround.  According to a
remark on #ffado, Windows is affected too.

  - NVIDIA NForce2's built-in FireWire controller works with ohci1394
with some luck (there were some negative reports) but does not work with
firewire-ohci.  Since this is very old on-board hardware, it is unlikely
that anybody is going to come up with a workaround.
http://bugzilla.kernel.org/show_bug.cgi?id=8828
-- 
Stefan Richter
-=====-==--= ==-- ==--=
http://arcgraph.de/sr/



