Message-ID: <59ad55d30711212033s2d3de7afq9f09b8d388baa9a8@mail.gmail.com>
Date: Wed, 21 Nov 2007 23:33:31 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
In-Reply-To: <47447333.1010802@joow.be>
MIME-Version: 1.0
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
	<47434DDD.3050807@redhat.com> <4743D47A.5030603@s5r6.in-berlin.de>
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
	<47447333.1010802@joow.be>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Nov 21, 2007 1:04 PM, Pieter Palmers <pieterp@joow.be> wrote:
...
> > We can do this in two ways: either add a new iso_receive ioctl that
> > takes the payload size and returns the iso cycle timestamps, or we can
> > just change the existing ioctl.  I think it makes more sense to just
> > add a new ioctl, even though it's probably just fedora that uses the
> > new stack at this point.
>
> I haven't looked at the juju API yet, but I guess it's now I have to ask...
>
> Does Juju have an API that allows me to specify a set of buffers to copy
> the packets in? i.e. one buffer into which all headers are put, and one
> where the payload is put as one big uninterrupted 'stream'?

It does but this will require an OHCI 1.1 chipset to work in a
zero-copy mode, since what you're describing is essentially the
dual-buffer iso-receive mode that's exclusive to 1.1.    OHCI 1.0 does
have a "throw away iso header" mode, which is what video1394 uses, but
it's not useful for audio since it 1) throws the header away and 2)
can only split out the ieee1394 iso header and not the iec61883
streaming headers.

The dual-buffer is ideal for receiving iec61883 streams, even though
it's a little tricky to use.  The idea of behind doing the software
fallback in-kernel is to make it easy for appications to take
advantage of dual buffer.  If the card doesn't support dual-buffer,
there will have be a memcpy somewhere to reassemble the stream anyway.

At this point there is no libraw1394 API for this functionality but
the juju ioctls gives access to this and we should define a few
libraw1394 extensions that exports this.  Suggestions welcome :)

cheers,
Kristian



