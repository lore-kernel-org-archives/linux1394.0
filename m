Message-ID: <59ad55d30712171204q7c2161b9w2db5bdb5b131018e@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:04:00 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: juju OHCI 1.0 support
In-Reply-To: <1197588031.3420.16.camel@pisces.mit.edu>
MIME-Version: 1.0
References: <1197588031.3420.16.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Dec 13, 2007 6:20 PM, David Moore <dcm@mit.edu> wrote:
> Kristian, Jarod, Stefan, and others,
>
> I've been testing juju today with libdc1394.  Among other things, I
> tried the OHCI 1.0 support (I forced it to be used on my OHCI 1.1 card
> instead of dual-buffer).
>
> It didn't work, but that doesn't surprise me much because looking at the
> code, there is no way for the packet-per-buffer support to infer the iso
> packet size needed based on the packet descriptors that libdc1394
> provides.

Right, one of the ioctl interface changes we need to make to make the
fallback work right is require userspace to provide the max packet
size when it queues up iso receive descriptors.

> Since dvgrab works, I imagine that the juju code relies on
> the assumption that userspace supplies exactly one descriptor per
> packet, and it deduces the packet size from this.  However, with
> libdc1394 this is not the case, and thus it fails.

Huh, when I wrote the libdc1394 juju backend, the backend was just
required to setup DMA for a fixed list of packets all of the same
size.  Which works for dualbuffer and for sw fallback.  Has this
changed?

> It also locked my machine hard.  I think the reason for the hang is that
> the OHCI 1.0 support does not handle page boundaries.  If a buffer
> happens to cross a page boundary, it does not split it into two
> descriptors like the dual-buffer code does, potentially writing over
> unrelated memory.
>
> But I think there are larger concerns:
>
> There's really no way to make the OHCI 1.0 fallback work unless it can
> figure out the packet size that the user wants.  Right now, there is no
> explicit way for the API to provide this information.  This implies that
> it needs to be added.

Agree.

> However, if we do add such a max_packet_size field, the whole benefit of
> dual-buffer is lost and we might as well use packet-per-buffer for
> everything.

No, we can make it work.  Just to recap: the way iso receive work
today is that userspace provides the size of the fixed header (at iso
context creation time), and at receive queue time provides the size of
the headers to receive (must be a multiple of the header size) the
size of the payload to receive and an index into the payload buffer.
Given this, we can't really fall back intelligently, but if we add the
maximum payload size (at context creation time), we can calculate how
may packet-per-buffer descriptors we will need at most (sizeof payload
/ max payload size, rounded up), which allows us to set up descriptors
just fine for software fallback.

Dual buffer mode can just ignore the max packet size and set up a dual
buffer as it does today.

cheers,
Kristian



