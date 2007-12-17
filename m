Subject: Re: juju OHCI 1.0 support
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171204q7c2161b9w2db5bdb5b131018e@mail.gmail.com>
References: <1197588031.3420.16.camel@pisces.mit.edu>
	<59ad55d30712171204q7c2161b9w2db5bdb5b131018e@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:19:12 -0500
Message-Id: <1197922752.27127.8.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, 2007-12-17 at 15:04 -0500, Kristian Høgsberg wrote:
> Right, one of the ioctl interface changes we need to make to make the
> fallback work right is require userspace to provide the max packet
> size when it queues up iso receive descriptors.
> 

After looking at firewire-cdev.h, I decided that we don't actually have
to change the API -- we can just enforce the semantics that most people
were assuming already:

Each struct fw_cdev_iso_packet corresponds to exactly one iso packet.

That way, the payload length determined by FW_CDEV_ISO_PAYLOAD_LENGTH
determines the packet size.

See my patch to the documentation for suggested improvements that would
nail this down.

> > Since dvgrab works, I imagine that the juju code relies on
> > the assumption that userspace supplies exactly one descriptor per
> > packet, and it deduces the packet size from this.  However, with
> > libdc1394 this is not the case, and thus it fails.
> 
> Huh, when I wrote the libdc1394 juju backend, the backend was just
> required to setup DMA for a fixed list of packets all of the same
> size.  Which works for dualbuffer and for sw fallback.  Has this
> changed?
> 

The way you set it up was such that there are 8 packets per struct
fw_cdev_iso_packet.  That doesn't work with the new packet-per-buffer
support.

> No, we can make it work.  Just to recap: the way iso receive work
> today is that userspace provides the size of the fixed header (at iso
> context creation time), and at receive queue time provides the size of
> the headers to receive (must be a multiple of the header size) the
> size of the payload to receive and an index into the payload buffer.
> Given this, we can't really fall back intelligently, but if we add the
> maximum payload size (at context creation time), we can calculate how
> may packet-per-buffer descriptors we will need at most (sizeof payload
> / max payload size, rounded up), which allows us to set up descriptors
> just fine for software fallback.

That's mostly true, except there is a bad case:

If a received packet has size smaller from the specified max packet
size, dual-buffer will behave differently from packet-per-buffer.
Specifically, dual-buffer will cause future packets to follow
immediately after the last byte of the "short" packet.
packet-per-buffer will cause the "short" packet to be padded with extra
bytes to bring it up to the max packet size.

I think this difference in behavior is not really acceptable, so thus we
should fall back to the packet-per-buffer behavior.

-David




