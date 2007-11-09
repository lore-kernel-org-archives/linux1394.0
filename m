Message-ID: <47344F24.70908@s5r6.in-berlin.de>
Date: Fri, 09 Nov 2007 13:14:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ffado kernel interface (was Re: [PATCH] firewire: fw-ohci: log
	a note about unsupported features)
References: <tkrat.1dcf589cd9600ca0@s5r6.in-berlin.de>
	<4725C209.5040109@joow.be> <473389FF.7090503@s5r6.in-berlin.de>
	<47343F2B.5000105@joow.be>
In-Reply-To: <47343F2B.5000105@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>> which interface does ffado use?  libraw1394, raw1394, video1394...?
>> I take it from the FAQ at ffado.org that you go through libraw1394, right?
> 
> Currently we use libraw1394 and the old stack.

Ah, then I guess that the current user reports about inability to run
ffado on Fedora are caused by Juju's OHCI 1.0 problem or/and whatever
undiscovered bugs in the stack or libraw1394's Juju backend.  From what
I heard, libraw1394 based apps like dvgrab 2 do work on Juju, if the
user has this... exotic?... OHCI 1.1 hardware.

> On the long run (i.e. the new stack) I think we will start using a more 
> 'raw' access to the device files since the ISO paradigm of libraw makes 
> life very difficult if you want low latency. I want direct (zero-copy) 
> access to the DMA buffers, and AFAIK the new stack provides this but 
> does not expose it through libraw. I was thinking of doing all 
> 'management' type tasks through libraw and using direct access for the 
> streaming. If I'm wrong about the library API for the new stack, things 
> change of course.

Perhaps a thin convenience layer to make use of Juju's iso features can
be added to libraw1394 in the long run.  (Of course before that, the
current Juju backend for libraw1394 has to be finalized and integrated
upstream before work on such new features could proceed...  By the end
of the year I will hopefully have some more time than I had recently for
things like these.)

> In any case support for the new stack is for post FFADO 2.0.

Good, thanks for giving directions.
-- 
Stefan Richter
-=====-=-=== =-== -=--=
http://arcgraph.de/sr/



