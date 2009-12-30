Message-Id: <1262171808.26782.1352241071@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4B26320E.6050009@ladisch.de> <4B322944.4060208@s5r6.in-berlin.de>
	<1261651910.2290.1351602927@webmail.messagingengine.com>
	<4B335CC8.70604@s5r6.in-berlin.de> <4B33B1C0.2070501@joow.be>
	<1261925559.16186.1351879829@webmail.messagingengine.com>
	<4B396B45.2040000@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet queueing
In-Reply-To: <4B396B45.2040000@s5r6.in-berlin.de>
Date: Wed, 30 Dec 2009 12:16:48 +0100
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> Clemens Ladisch wrote:
> >> Unless dual-buffer can be made to work such that it splits a packet
> >> into 3 pieces: header, audio and midi. But AFAICT that's not possible.
> > 
> > An AMDTP packet's quadlets are organized like this (Header/Pcm/Midi),
> > assuming four capture channels: HHPPPPMPPPPMPPPPM...  With scatter/
> > gather support and enough DMA descriptors, this would actually be
> > possible (but would melt down the memory bus).  ;-)
> 
> But the CIP packets are of variable length ( = contain a variable number
> of AM824 events); like this in non-blocking mode:
> 
> 	HHPPPPMPPPPMPPPPMPPPPM
> 	HHPPPPMPPPPMPPPPM
> 	HHPPPPMPPPPMPPPPM
> 	HHPPPPMPPPPMPPPPMPPPPM
> 
> or like this in blocking mode:
> 
> 	HHPPPPMPPPPMPPPPMPPPPM
> 	HH
> 	HHPPPPMPPPPMPPPPMPPPPM
> 	HHPPPPMPPPPMPPPPMPPPPM
> 
> If the receiver knew beforehand what the size of each CIP packet will
> be, it could in fact construct either packet-per-buffer DMA programs or
> dual-buffer DMA programs which let the controller write it all into
> three separate page-wise contiguous buffers, i.e.
> 
> 	HHHHHHHH
> 	PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP
> 	MMMMMMMMMMMMMM
> 
> But if the receiver can _not_ predict the actual size of each CIP
> packet, then it can at best use dual-buffer to contiguously write into
> _two_ buffers, but not three.

When the second buffer of a dual-buffer descriptor overflows, the
controller continues into the second buffer of the next descriptor.
So one would need one descriptor for each PPPP and each M part; only
a few of them (at the start of each packet) would have their first
buffer filled (with iso and CIP headers).

But this is insane, and ALSA can handle PPPP_ buffers anyway.


Best regards,
Clemens



