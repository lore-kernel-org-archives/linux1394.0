Message-ID: <20030109204710.72182.qmail@web12003.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: Packet per buffer mode
In-Reply-To: <1042139939.14324.161.camel@stevek>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 12:48:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have toyed around with IP over 1394 and buffer-fill
mode does work, but the packet-per-buffer mode does
make the most sense.  I wrote a small module a while
back whose sole purpose was to pick up async streams
(it was really developed for arp packets) off of the
broadcast channel, and pass them to a module similar
to eth1394 for processing.  This module utilised the
buffer-fill mode.  It worked fairly well (flooding the
network with broadcasts had a tendency for it to crack
at the seams, but under normal operation all was
well), but it is horribly out of date.  But if anyones
interested in having a look, let me know....it's
pretty straight forward stuff.  

These days I find that the gasp branch works rather
well.  I’m not sure how far the new release has
drifted from the gasp implementation though.  

Cheers,
Brad
--- Steve Kinneberg <kinnebergsteve@acmsystems.com>
wrote:
> I've worked on RFC 2734 compliance for eth1394 on
> and off for a while,
> so I figured I'd chime in here.
> 
> I'm not very familiar with the new ISO code, but
> from what I understand
> from its goals, it will not be appropriate for
> eth1394 usage.  eth1394
> actually needs async streams.  Async streams are
> received via ISO
> receive contexts for OHCI cards (I don't know how it
> is for PCILynx) and
> transmitted with the async transmit context.  RFC
> 2734 mandates that ARP
> request be sent using an async stream in the GASP
> packet format.  Since
> ARP requests are relatively small and occur very
> infrequently, only
> packet-per-buffer mode on OHCI cards would really be
> acceptable.  (As a
> side note, I've found that it takes about 80 ARP1394
> packets to fill a
> 4k buffer.)
> 
> My suggestion would be to leave the new ISO
> implementation as is for
> actual data streams (i.e., video, audio, data
> collection, etc.) and
> develop a new code path for async stream reception. 
> The 2 really have
> different purposes.  Also, I would not make the
> async stream reception
> code path dependent on DMA functionality.  Async
> streams are not ideal
> for sending large amounts of data (no guaranteed
> bandwidth, no
> guaranteed time of delivery, and no acknowledgment
> of packet reception).
> 
> 
> Matt,
> I can send you a large, aging patch that I posted to
> the list a couple
> months back so that you can see what I've done.  I
> don't currently have
> time bring it up to date with the latest trunk
> version.  A brief summary
> is that it adds async stream support to ohci1394 and
> the core ieee1394
> stack.  It changes eth1394 to use GASP ARP packets
> per the RFC.  It
> changes video1394, and dv1394 to work with ohci1394
> differently when
> grabbing an ISO receive context (these changes have
> not been tested).
> There are also some change for improved IRM
> capabilities.
> 
> 
> On Thu, 2003-01-09 at 06:57, Dan Maas wrote:
> > Wait, I just thought of something - right now the
> iso reception code
> > uses buffer-fill mode, where one buffer
> corresponds to one page of
> > memory (usually 4096 bytes). I could fairly easily
> add a parameter to
> > break each page into more than one buffer... If
> you plan to receive
> > very small packets you could just use many
> buffers/page, and you'd get
> > interrupts much sooner that way. Sound good?
> > 
> > Dan
> > 
> > 
> > 
> >
>
-------------------------------------------------------
> > This SF.NET email is sponsored by:
> > SourceForge Enterprise Edition + IBM + LinuxWorld
> = Something 2 See!
> > http://www.vasoftware.com
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> >
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> 
> 
> 
>
-------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld =
> Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________________________
Do you Yahoo!?
Yahoo! Mail Plus - Powerful. Affordable. Sign up now.
http://mailplus.yahoo.com



