Message-ID: <439DCCBF.3000506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>	 <439C4D48.8000702@s5r6.in-berlin.de> <1134394275.2345.49.camel@localhost>
In-Reply-To: <1134394275.2345.49.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 11:18:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> On Sun, 2005-12-11 at 17:01 +0100, Stefan Richter wrote:
>>IR/IT *contexts* are resources of a FireWire 
>>interface, i.e. of a FireWire card's link layer controller. OTOH, 
>>*channels* are a resource of a whole bus --- consisting of all nodes on 
>>the bus ---, not just of a card.
> 
> I found why I mixed things a bit... I had this article from Point Grey
> in mind, among others:
> 
> http://www.ptgrey.com/support/kb/index.asp?a=4&q=146
> 
> It says:
> 
> "MAXIMUM NUMBER OF DMA CHANNELS
> The number of simultaneous DMA channels (also known as isochronous
> transmit / receive contexts) supported by the card determines the number
> of IEEE-1394 cameras that can be running (streaming images) at the same
> time. Although the 1394a standard limits the maximum number of
> simultaneous isochronous channels to 16, there is currently no host
> adapter that is capable of supporting 16 channels."
> 
> So it looks like from their POV it's the same. Is there a place where
> the difference is explained? Any pointer would be appreciated.

Channels (and bandwidth) are explained in IEEE 1394 or in Don Anderson's 
FireWire book. IR/IT contexts (DMA contexts) are explained in the OHCI 
specification, which is available at no cost. There is a link to OHCI 
1.1 at www.linux1394.org.

Channels are to isochronous packets what node IDs are to asynchronous 
packets. While you send async packets to a specific node (or to the 
broadcast node ID), you are sending iso packets to a channel. So a 
channel is actually just another kind of address.

On the listener side, asynchronous packets are received if their node ID 
is the listener's ID or the broadcast node ID. Isochronous packets are 
however received if the listener decided to listen to one or more 
channels. So a channel is merely an address where the recipient selects 
freely under which addresses he can be reached, multiple nodes may take 
on the same address, and senders have no way to know who may receive 
their transmission.

If you have multiple async senders, they may send to the same address 
(node ID) at once, because the recipient is able to distinguish these 
different transmissions by the sender address and transaction label in 
the headers of async packets. This is not possible with iso 
transmissions: If there are multiple iso senders, they should not send 
to the same address (channel) because headers of iso packets carry 
neither sender address nor a transaction label.

The upshot is, channel numbers are some kind of address. Now about DMA 
contexts.

OHCI chips provide 7 kinds of DMA: Asynchronous receive DMA, 
asynchronous transmit DMA, isochronous receive DMA, isochronous transmit 
DMA, self-ID receive DMA, physical receive DMA, physical response DMA. 
Each DMA (or DMA controller if you like) may support one or more data 
streams by itself --- which means it can have one or more contexts.

OHCI 1.1 table 1-1 shows how many contexts an OHCI compliant hardware 
has to support at minimum and how many contexts may be implemented at 
best: 2x AR, 2x AT, 4...32x IR, 4...32x IT, 1 Self-ID. (Ignore physical 
receive and response.)

I have never heard that shortage of AR/AT DMA contexts had been a 
problem. (That's because of the asynchronous nature of these 
transmissions.) Lack of IR/IT DMA contexts however is clearly a problem. 
Especially IR contexts are rare. A single node does seldom transmit many 
streams at once, but reception of multiple streams by the same node is a 
common use case.

Now we are finally getting back to what the article by Point Grey said. 
They, somewhat sloppily, used the term "channel" for "DMA context" 
because in case of IT DMA, each channel you send to requires one DMA 
context on the link layer controller of the sending node.

It is a little different for IR DMA: All but one context may be used to 
listen to one channel each, similar to IT. One context however may be 
used to listen to multiple channels at once. This is the multi channel 
reception mode.

Multi channel reception has further restrictions, besides being only 
implemented for one context: If an IR context is configured for multi 
channel instead of single channel, it must also be configured for buffer 
fill mode (packets are divided to fit buffer boundaries) and iso header 
mode (headers must not be discarded --- well, that's understandable, 
since software must take the intermixed stream packets apart, thus needs 
the channel header field). I suppose these limitations of multi channel 
reception mode lead to practical problems. However I can't tell what 
problems these might be since I have no experience with isochronous 
applications at all.

So the notion that 1 context corresponds to 1 channel is only true for 
isochronous transmission, but not for isochronous reception.

Keep in mind though that we are speaking solely about OHCI hardware, not 
any other kind of FireWire link layer controller. So again, a "channel" 
is a bus-wide address defined by IEEE 1394 whereas a "DMA context" is a 
local programmable hardware facility defined by OHCI. IEEE 1394 is not 
concerned with DMA. And one nit: Neither spec uses a term "DMA channel".
-- 
Stefan Richter
-=====-=-=-= ==-- -==--
http://arcgraph.de/sr/



