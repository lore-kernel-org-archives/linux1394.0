Date: Thu, 26 Mar 2015 20:50:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Driver traffic sniffing?
Message-ID: <20150326205048.3558be04@kant>
In-Reply-To: <CAEwokKEBZPccfZWuF7tW=WfidSDegHC9dBJ_S4irQH+g30XGTQ@mail.gmail.com>
References: <418E609A439.00000165magnusla@inbox.com>
	<CAEwokKEBZPccfZWuF7tW=WfidSDegHC9dBJ_S4irQH+g30XGTQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: timecop <timecop@gmail.com>, Magnus La <magnusla@inbox.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 25 timecop wrote:
> On Wed, Mar 25, 2015 at 12:11 AM, Magnus La <magnusla@inbox.com> wrote:
> > Hi,
> >
> > I've been searching for a way to sniff the firewire traffic of a system
> > (via the driver). All my searches for doing this in linux have ended with
> > the requirement to buy a NON-OHCI compliant card (based on TI PCILynx-2
> > and then using the nosy-driver). But buying one of those doesn't seem to
> > be that easy nowadays.
> 
> Buying pcilynx2 card is easy - unibrain makes them and they're a
> standard stock item -
> http://www.unibrain.com/products/fireboard-400-1394a-lynx-2-pci-adapter/
> https://www.1394store.com/eshop/product.asp?dept_id=41&pf_id=1701
> 
> > However, to me it seems that that would only be required if one wanted
> > to sniff the traffic between two other firewire devices (which is not
> > possible on OHCI-compliant cards since the traffic aimed at another
> > devices must be dropped). But in many cases it would probably be
> > perfectly acceptable to just sniff the traffic that is leaving/arriving
> > the firewire driver (that is, only between my system and the connected
> > firewire device).
> >
> > This is possible in Windows, on any OHCI-compliant card, via
> > applications such as bushound.
> >
> > I might be blind but I can't find anyone doing that or even discussing
> > the possibility in Linux so it makes me wonder if I'm missing something
> > obvious, is it not feasible? Is something available to do this?
> 
> Probably because nobody was interested in debugging and logging
> traffic on the same machine for performance/whatever reasons.

Limited logging of local traffic has been interesting and useful and,
in fact, possible even in the old Linux 2.4 and 2.6 drivers by means of
a build-time configuration option, and in the current 2.6/3.x/4.x drivers
by means of a run-time configuration option:

$ modinfo firewire-ohci
[...]
parm:           debug:Verbose logging (default = 0, AT/AR events = 1, self-IDs = 2, IRQs = 4, busReset events = 8, or a combination, or all = -1) (int)
[...]

However, this logs merely contents of selfID packets and of quadlet-sized
read and write packets, some header data of other asynchronous packets,
and IRQ events.  This alone has already fulfilled quite a few debugging or
diagnostics needs.

I have been thinking that this logging should be extended to 8-byte-sized
payloads of asynchronous packets, or maybe even more.  Lack of spare time
held me back from actually implementing this.

This little debug feature uses the kernel log which makes it easy to use
for ad hoc diagnostics even when working together with less experienced
Linux users.  On the other hand, the kernel log is not (yet?) a proper
interface for full I/O capture.

As far as I remember, Magnus is the first person to ask for full traffic
sniffing on the local link layer controller.  Perhaps there are more
people looking for such a feature but somehow have not found their way to
linux1394-{devel,user} yet.  Or perhaps most people who need such a
feature rather need it in combination with proprietary device control
applications that run on proprietary OSs, not on Linux.

By the way, there are several possible layers at which you could hook into
the local traffic on Linux:
  - Add debug logging to the application itself,
  - add debug logging to libraw1394 if the application is libraw1394 based,
  - add debug logging to firewire-core if the application is a high-level
    kernel driver or is <linux/firewire-cdev.h> based,
  - add debug logging to firewire-ohci (as Magnus suggested).

Note that it is not possible to capture traffic which the OHCI link
handles in its physical response unit.  This includes inbound requests to
a few IEEE 1212/ IEEE 1394 base registers and, if actively enabled by the
kernel drivers, to the low 4 GB of IEEE 1212 address space.  Physical
responses are not a Linux specific feature but an OHCI specific feature.
-- 
Stefan Richter
-=====-===== --== ==-=-
http://arcgraph.de/sr/



