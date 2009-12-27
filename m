Message-Id: <1261925559.16186.1351879829@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4B33B1C0.2070501@joow.be>
References: <4B26320E.6050009@ladisch.de> <4B322944.4060208@s5r6.in-berlin.de>
	<1261651910.2290.1351602927@webmail.messagingengine.com>
	<4B335CC8.70604@s5r6.in-berlin.de> <4B33B1C0.2070501@joow.be>
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet queueing
Date: Sun, 27 Dec 2009 15:52:39 +0100
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
> > Well, perhaps the 256 bytes restriction could be lifted for kernel
> > drivers, but would that make sense?

>>>From what I've seen, the iso buffer is intended to be mapped into user
space, while the header is intended to be used by kernel drivers.  If
the kernel driver has to go through all of the data anyway, it does not
make sense to split the buffer into two parts whose memory is managed
in different ways.

Furthermore, having only one big buffer saves one DMA descriptor.

> > Furthermore, do you see a future of dual-buffer DMA in your driver?
> 
> Given the fact that dualbuffer mode allows for zero-copy DMA there could 
> be (significant) improvements for audio drivers. Unfortunately the spec 
> writers decided to multiplex midi into the audio stream which in 
> practice prevents zero-copy of the audio frames.

It prevents zero-copy of the MIDI data, but I can pick out those bytes
from the interrupt callback.  The audio data can still be written to the
userspace-visible buffer, and it is possible to tell userspace to ignore
the MIDI data.

Anyway, dual-buffer support requires a different API that does not use
packets as central concept, so feel free to kill the existing code.

> Unless dual-buffer can be made to work such that it splits a packet
> into 3 pieces: header, audio and midi. But AFAICT that's not possible.

An AMDTP packet's quadlets are organized like this (Header/Pcm/Midi),
assuming four capture channels: HHPPPPMPPPPMPPPPM...  With scatter/
gather support and enough DMA descriptors, this would actually be
possible (but would melt down the memory bus).  ;-)


Best regards,
Clemens



