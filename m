From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030302181625.B2019@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>; from Mathias.Sundman@sungard.se on Sun, Mar 02, 2003 at 09:45:03PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 15:22:54 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Just wanted to let you know that I=B4ve tested your backport of rawiso.

Thank you for the report!

> Now i=B4m running my dvts-clone on kernel 2.4.20 with linux1394-rev810
> 2.4 bransch and libraw-rev103. It=B4s working fine with both raw1394
> reception and transmission, aswell as transmitting with dv1394.

Excellent!

> Also, with this kernel and version of ieee1394 drivers it seems much
> more stable over bus resets. I=B4ve pulled my cables in and out during
> transmission about 50 times now, and have only got stuck in "In Bus
> Reset" once. On 2.5.59 with linux1394-rev-758 it happend about one
> time out of five.

Hmm, this is the opposite of my experience - I find less bus reset
problems in trunk! :) (in my case, with linux-2.4 branch I often see
"interrupt storms" caused by ohci1394 continually resetting itself -
and I see "SelfID complete received outside of bus reset" a lot)

> Okey, what will libiec61883 contain? Will it have a dv1394 version
> written on top of rawiso?

Yes. Here is my plan for libiec61883:

- CIP header insertion
- packet rate control (numerator/denominator algorithm)
- DV protocol handling
- MPEG-2 protocol handling
- AMDTP protocol handling (possibly with an ALSA or JACK plug-in)
- CMP plug management (via a user-space daemon)

For DV, MPEG-2, and AMDTP, there will be a C library interface for
handling streams, as well as small command-line programs to transmit
and receive streams. (e.g. "dvin" will receive DV on stdout, "dvout"
will transmit DV from stdin).

I am also considering ways to make zero-copy transmission and
reception better in rawiso. Both you and Travis Griggs have pointed
out that the current callback-based approach is less than ideal
(because you can't access the DMA buffer outside the callback).  I am
thinking about adding a "manual streaming" API, that works almost like
the callback API, except your application would have complete control
over the DMA buffer and packet queue.

> Btw, handling bus resets in dv1394, with raw1394 worked fine.

Great.

Dan



