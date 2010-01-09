Message-ID: <4B48A513.1050900@s5r6.in-berlin.de>
Date: Sat, 09 Jan 2010 16:47:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: OHCI PME events from D3?
References: <20100108185956.GA3732@srcf.ucam.org>
	<4B488D13.80008@s5r6.in-berlin.de>
	<4B489E14.1090509@s5r6.in-berlin.de>
	<20100109153304.GA15411@srcf.ucam.org>
In-Reply-To: <20100109153304.GA15411@srcf.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: linux1394-devel@lists.sourceforge.net

Matthew Garrett wrote:
> On Sat, Jan 09, 2010 at 04:17:40PM +0100, Stefan Richter wrote:
> 
>> PS:  This is what I wanted to say.  Mere plug-in or similar activity on
>> the 1394 bus is not an occasion at which a 1394 OHCI in D3_hot generates
>> PMEs.  One of the remote nodes would actively have to send a special
>> packet, but in practice, 99.99% of all nodes don't do so.
> 
> Ah, ok - that clarifies things. I'd naively assumed that link on 
> corresponded to a device being attached, but in the absence of that I'm 
> clearly not going to be able to use D3 in a user transparent manner. 
> I'll look into whether D1 produces measurable power savings and try 
> implementing that.

Alas D1 support is not mandatory according to OHCI 1394.  I have no idea
how widespread support for it is, nor how well it works in actual
implementations.

AFAIU the driver needs to
  - prevent upper layers from future transmissions until after resume,
  - stop the transmit DMA contexts (there are two async transmit
    contexts and a variable number of isoch transmit contexts),
  - clear the ack_tardy bit in the IntEvent register,
  - have relevant interrupt event types set to 1 in the IntMask register
before D0->D1 transition, and the reverse in D1->D0.
-- 
Stefan Richter
-=====-==-=- ---= -=--=
http://arcgraph.de/sr/



