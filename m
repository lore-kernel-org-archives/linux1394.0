Message-ID: <404CFC88.5090503@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org>	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>	 <404A1C27.6060401@bitplanet.net>	 <1078633886.2625.62.camel@kino.dennedy.org>	 <404B1458.8070807@bitplanet.net> <1078674859.26273.11.camel@kino.dennedy.org>
In-Reply-To: <1078674859.26273.11.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  8 15:24:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, dmaas@dcine.com

Dan Dennedy wrote:
> [...]
> Yes, I was reviewing it against the spec. For DV, we have been using the
> ohci cycle time register plus some offset for the syt. While I was aware
> there is also a way to "synthesize" syt, this will be my first endeavor
> using this approach. I'll be sure to let you know how it goes or ask for
> help if needed.

I look forward to hearing how it works out, and of course, send me any 
questions you have about the code.  I'm getting my hands on a 
DV-camcorder and an MPEG-2 camcorder, so I'll be able do some 
experiments my self soon.

I would say that when you're streaming out data from a harddrive you're 
always synthesizing syts.  There's no inherent timing in the DV-data on 
the disk so you use the bus clock to drive the data out on the bus.  In 
the absence of lost cycles, the method you've been using (cycle time 
register plus offset) gives the same result as the general packetizer: 
the first packet in every frame is timestamped and the timestamp is 
advanced with 320 cycles (PAL DV).

[...]

> Per Dan Maas' e-mail I forwarded to you, it is agreed as LGPL. I will
> make this change as I build my working copy in preparation for check
> into svn. I plan to check in even if very broken in some places just to
> get a seed planted. I find projects tend to grow once some roots are
> established in a source repository rather than just sitting in someone's
> filesystem directory. :-)

I agree, it's the same approach I've taken - there are loose ends and 
things to discuss, but let's put it in svn and work from there.  There 
is already a repository on svn.linux1394.org, but I'm not sure what the 
permissions are:

	svn://svn.linux1394.org/libiec61883/trunk

Are you planning to import my 0.1.0 snapshot with the license changes, 
prefix changes and the plug code to this repository?  I think we should 
get this in sooner rather than later, we can add the DV and MPEG-2 
transmit code in a later revision.

Kristian



