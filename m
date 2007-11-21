Message-ID: <59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
Date: Wed, 21 Nov 2007 11:49:01 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
In-Reply-To: <4743D47A.5030603@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
	<47434DDD.3050807@redhat.com> <4743D47A.5030603@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 21, 2007 1:47 AM, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Jarod Wilson wrote:
> > I'd have to try some captures with the ieee1394 stack while watching top
> > to tell if the CPU load was considerably higher or not. My xeon box is
> > somewhere in low single-digit cpu % usage and my EPIA M10k (1GHz via c3)
> > is less than 30% utilized during capture, which seems reasonable enough
> > at first glance.
>
> Yes, looks OK, although I too have no comparison with the old stack
> (yet).  Then the packet drops and artifacts remain as target for
> optimizations (or if necessary ABI extensions or changes).

We've been discussing two changes to the ioctl interface: 1) have
userspace specify the max packet size to expect and 2) return cycle
time for each packet.  The first change is to allow a better software
fallback implementation and it turns out to be a complicated affair
due to the way dual-buffer descriptors work.  But in short, the juju
API lets userspace specify a number of bytes for receiving headers and
a number of bytes for receiving payload.  If we have to break this
down into a number of packet-per-buffer descriptors, we need to know
how much payload to allocate per descriptor.  The second change is to
better support the audio use case that we discussed a while back, and
I think it's pretty straight forward.

We can do this in two ways: either add a new iso_receive ioctl that
takes the payload size and returns the iso cycle timestamps, or we can
just change the existing ioctl.  I think it makes more sense to just
add a new ioctl, even though it's probably just fedora that uses the
new stack at this point.

cheers,
Kristian



