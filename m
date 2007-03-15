Message-ID: <59ad55d30703151211t31c6e54ew2e648aeca9901c19@mail.gmail.com>
Date: Thu, 15 Mar 2007 15:11:06 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: video1394 timestamp problem
In-Reply-To: <1173978952.15642.18.camel@aries.csail.mit.edu>
MIME-Version: 1.0
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be> <20070315115932.GA16955@ingate.macqel.be>
	<45F94A3D.7000304@s5r6.in-berlin.de>
	<20070315144712.GA22130@ingate.macqel.be>
	<45F97381.2070508@s5r6.in-berlin.de>
	<1173977299.15642.6.camel@aries.csail.mit.edu>
	<45F97D0E.3030305@s5r6.in-berlin.de>
	<1173978952.15642.18.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>, Pieter Palmers <pieterp@joow.be>

On 3/15/07, David Moore <dcm@mit.edu> wrote:
> On Thu, 2007-03-15 at 18:06 +0100, Stefan Richter wrote:
> > David Moore wrote:
> > > At the moment video1394 discards the cycle time,
> >
> > Even if the VIDEO1394_INCLUDE_ISO_HEADERS flag is set? This enables the
> > isochHeader bit in the IR DMA ContextControl if I'm not mistaken.
>
> Yes, you're right.  In that case they are included, but we don't expose
> that feature in libdc1394 since if you enable it, you get all the ISO
> headers interleaved with the frame and it's no longer "zero-copy" to get
> the whole frame.  At that point, you might as well be using raw1394 for
> the ISO streaming.

Ah, that's my cue :)  The new stack supports giving you a timestamp
*and* stripping the headers.  I always enable the isochHeader bit, but
use the dual buffer receive mode to strip the ieee1394 header and the
ohci packet trailer (which has the cycle time) to another buffer.  The
iso interrupt event relayed to user space have the cycle time of the
first packet in the batch, and all the payload will be placed
un-interleaved in the mmap'ed buffer.

Kristian



