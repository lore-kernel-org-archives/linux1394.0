Message-ID: <4B33B1C0.2070501@joow.be>
Date: Thu, 24 Dec 2009 19:24:00 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet	     queueing
References: <4B26320E.6050009@ladisch.de>
	<4B322944.4060208@s5r6.in-berlin.de>	<1261651910.2290.1351602927@webmail.messagingengine.com>
	<4B335CC8.70604@s5r6.in-berlin.de>
In-Reply-To: <4B335CC8.70604@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

> 
> Furthermore, do you see a future of dual-buffer DMA in your driver?

Given the fact that dualbuffer mode allows for zero-copy DMA there could 
be (significant) improvements for audio drivers. Unfortunately the spec 
writers decided to multiplex midi into the audio stream which in 
practice prevents zero-copy of the audio frames. Unless dual-buffer can 
be made to work such that it splits a packet into 3 pieces: header, 
audio and midi. But AFAICT that's not possible.

So the short answer is: even with dual-buffer it will be difficult to 
implement zero-copy DMA in practical cases, and therefore dual-buffer 
isn't very important.

Regards,

Pieter



