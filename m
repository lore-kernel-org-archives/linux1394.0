Message-ID: <48CF6C19.2030304@s5r6.in-berlin.de>
Date: Tue, 16 Sep 2008 10:19:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>	
	<48CB7A60.3080506@s5r6.in-berlin.de>	
	<1221325864.3323.3.camel@pisces.mit.edu>	
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>	
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>	
	<1221348310.3323.20.camel@pisces.mit.edu>	
	<48CCCDEB.2080405@s5r6.in-berlin.de>
	<1221451728.3323.50.camel@pisces.mit.edu>
In-Reply-To: <1221451728.3323.50.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> My patch did consolidate the packets end-to-end "correctly".  However,
> it turns out that the dual-buffer support in some cases does not
> consolidate packets.  In fact, libraw1394 deliberately takes advantage
> of this so that packets are not consolidated when using libraw1394.
> 
> This poses quite a conundrum.
> 
> Basically, if fw_cdev_iso_packet is enqueued to juju such that
> HEADER_LENGTH only has room for a single packet, dual-buffer will only
> capture a single packet in that portion of the payload, even if the
> payload length is longer than the packet.  If the packet payload crosses
> a page boundary, more than one packet might be captured depending on its
> size.
> 
> libraw1394, however, deliberately structures its fw_cdev_iso_packet
> enqueuing so that a page boundary is never crossed.  In effect, it is
> emulating packet-per-buffer support with dual-buffer.  (Unfortunately
> libraw1394 may break with packets larger than 4096 bytes).

The "packet size must not exceed PAGE_SIZE" problem is an old one of the 
linux1394 stack.  It is also present with AR DMA and/or AT DMA.  I was 
not aware though that the issue extends even into userspace into 
libraw1394.  Needless to say, some libraw1394 users would like to get 
this fixed, and my hope was that switching to juju would fix it.

> At this point, I am REALLY tempted to just remove dual-buffer support
> from juju and use packet-per-buffer for everything, with no
> consolidation.  It is basically impossible to define the API in such a
> way that it provides a consistent method for concatenating packets.
> 
> For example, say you want to capture about 1000 iso packets, and you
> want them captured in a single buffer end-to-end with no gaps, even
> though the packets might be of variable size.  This is exactly the
> application envisioned for dual-buffer support in juju.  Unfortunately,
> there's no way to implement what I've described in the general case.
> The problem is that for each page of payload, you would need to allocate
> 4000 bytes of buffer space for the headers.  Thus, you are effectively
> doubling your memory needs.  Furthermore, the buffer used for headers is
> consistent DMA memory which we shouldn't be wasting.
> 
> I think I've brought up the subject of eliminating dual-buffer support
> in the past, but Kristian managed to talk me out of it.
> 
> Any thoughts Stefan?

Others should comment.  Due to my continued ignorance of everything 
isochronous, I have hardly an idea of what we are talking about here.

If there is no notable benefit of dual-buffer mode, then it should be 
removed.  There are two costs associated with having two IR DMA modes:
   - More code == lesser maintainability, including lower chances that
     "outsiders" familiarize themselves with the code and help maintain
     it.
   - Different chips driven differently == chip-specific quirks are more
     likely to pop up.  How many man hours did the TSB43AB22 31bit DMA
     quirk waste already?

Right now dual-buffer mode /does/ have a benefit though:  OHCI 1.1 
variants of VIA controllers happen to be usable with dvgrab in 
dual-buffer mode but not in packet-per-buffer mode.  Of course we have 
to fix packet-per-buffer mode on VIA chips eventually since most of them 
are sold dumbed down to OHCI 1.0.

Another thing:  Would it be justified to implement payload concatenation 
by means of dual-buffer as a feature only available with OHCI 1.1 chips, 
i.e. not attempt to emulate it with OHCI 1.0 chips?  Of course this 
would limit is application to cases in which people can control what 
card they use.  All machines with OHCI 1.0 controller and no spare 
PCI/CardBus/PCIe/ExpressCard slot would be excluded from the feature. 
Also, it is not exactly straight-forward and not necessarily cheap to 
purchase a card that is known to implement OHCI 1.1, sadly.

And what about payload concatenation for formats with a known fixed 
packet size?  All(?) IIDC formats would be covered by this, wouldn't 
they?  What about audio --- is uncompressed audio with known fixed 
packet size the common case?
-- 
Stefan Richter
-=====-==--- =--= =----
http://arcgraph.de/sr/



