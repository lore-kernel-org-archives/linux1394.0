Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4758179C.90706@redhat.com>
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<4755C9F7.6090700@s5r6.in-berlin.de> <47560512.3030203@redhat.com>
	<1196821290.16766.5.camel@pisces.mit.edu> <4756DCB1.8010908@redhat.com>
	<1196904949.7108.10.camel@spiff>  <4758179C.90706@redhat.com>
Date: Thu, 06 Dec 2007 11:31:35 -0500
Message-Id: <1196958695.28500.14.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Thu, 2007-12-06 at 10:39 -0500, Jarod Wilson wrote:
> Damien Douxchamps wrote:
> >>> If you are getting segfaults, backtraces would be greatly appreciated.
> >> I'll get one together sometime today. Guess its time I join up w/the
> >> libdc1394 and coriander mailing lists...
> > 
> > Please do. ;) It's a very good time to debug since we'll have the code
> > freeze of libdc1394 next Monday.
> 
> As it turns out, my segfault on x86_64 is probably less interesting now,
> as updating both coriander and libdc1394 from two days ago to yesterday
> eliminated the segfault, and I was able to use coriander on the x86_64
> box. Still no luck yet with any ohci 1.0 cards though. Getting on lists
> is on my todo list for today.
> 

I did some testing with juju and libdc1394 yesterday.  I think I found a
few problems in juju:

libdc1394 uses the FW_CDEV_ISO_SKIP flag to sync up the start of each
frame with the right iso packet descriptor.  However, in juju the code
that handles that flag: "if (packet->skip) ..." near the start of
ohci_queue_iso_receive_dualbuffer(), looks strange to me.  It is
creating a descriptor with a "first_size" but no data length for either
the first or second buffer.  Is that even allowed by OHCI?  Looking at
the spec, I can't say it's definitely not allowed, but I get strange
results on my card (TSB43AB22/A) that go away when I turn off
FW_CDEV_ISO_SKIP.

I think a better solution would be to provide this first descriptor with
a data length to capture the full header, but 0 length for the second
buffer.  The descriptor that follows can have its header buffer offset
by the amount used by the first descriptor.

Another problem:

The number of iso descriptors that can be allocated is fixed by the
constant ISO_BUFFER_SIZE.  I find that with libdc1394, this space is
generally exhausted if I allocate an image queue larger than about 3MB.
What's worse is that the allocation failure happens in the middle of
ohci_queue_iso_receive_dualbuffer() and does an early return.  This
botches the state of the DMA program and I don't think it can be
recovered from.  I think the only proper solution to this problem is to
dynamically allocate new descriptor memory space as necessary.

Anyways, the symptoms observed in libdc1394 for both of these failures
is that the dequeue() command waits forever after capturing about 3-4
frames successfully.

-David




