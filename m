Subject: Re: Minimize the latancy of DVTS
Message-ID: <OF5B055A7C.050688F3-ONC1256CCD.0006D312@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 17:29:09 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > What is diffrent with using this value and transmit with
> > raw1394_iso_xmit_write() than using the callback API and
> > the cycle number supplied there?
>
> You *may* be able to get things working with the write() API, but as
> the author of rawiso I highly recommend the callback API for this
> application :). The write() API is intended for low-bandwidth
> applications that don't send a packet each cycle and don't need to
> know the correct cycle number. The callback API is specifically
> intended for high-bandwidth streaming applications like DV.

Guess you=B4re right(Ofcource you are :)). It just bothers me that
I should have to do another unneccessary memcpy. First from the
IP packet into my own buffer, and then from there into the DMA
buffer. With an API like the write() API, there would only be
one memcpy.

This software will run in a type of "embedded system", with
limited CPU resources, so I=B4m just trying to make it as
efficient as possible, but now that you=B4re saying that the
"next layer" is more efficient when used with the callback
API, so now I don=B4t know really what to do... Guess I=B4ll
have to take your advice and stick to the callback API, or
write my own "mid-layer" API optimized for this.

Another nice type of API would have been something like
the dv1394 API, where you could mmap the DMA buffer into
userspace, and fill it with CIP packets from there. Then
again, it would only be one memcpy.

/Mathias






