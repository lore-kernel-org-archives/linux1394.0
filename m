Message-ID: <4FCF070E.50700@ladisch.de>
Date: Wed, 06 Jun 2012 09:30:22 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: help with IEC61883 and IEEE1394 / IEEE1722
References: <4FCE4EE0.9030804@web.de>
In-Reply-To: <4FCE4EE0.9030804@web.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Kuhr <christoph.kuhr@web.de>
Cc: linux1394-devel@lists.sourceforge.net

Christoph Kuhr wrote:
> im currently trying to write an audio video bridging library.
>
> AVB (IEEE 802.1AVB)

And what is at the other end of the bridge?  ALSA/V4L2?

> uses a Layer2 AV transport protocol, IEEE 1722 called avbtp.
> It encapsulates the IEC 61883 Protocol, so my idea was to just adapt
> libiec61883 to libieee1722.
> I wanted to implement a new handler, overload functions and an enum type
> for choosing the physical layer (fw/avb).

There aren't many applications using libiec61883.  As far as audio is
concerned, FFADO uses libiec61883 only for CMP and implemente AMDTP
itself (together with lots of other FireWire-specific stuff).

> But now that i started with the code im not quite sure if this is going
> to work.

Why?


Regards,
Clemens



