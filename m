Message-ID: <4899BD3C.5040100@s5r6.in-berlin.de>
Date: Wed, 06 Aug 2008 17:03:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Agere FW323 ?
References: <20080806084544.20502.qmail@stuge.se>	<48998493.1030408@s5r6.in-berlin.de>	<48998C55.7010405@s5r6.in-berlin.de>	<20080806084544.20502.qmail@stuge.se>	<48998493.1030408@s5r6.in-berlin.de>
	<20080806141445.13940.qmail@stuge.se>
In-Reply-To: <20080806141445.13940.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> On Wed, Aug 06, 2008 at 01:01:39PM +0200, Stefan Richter wrote:
>> 1.) FW323 can be configured by the card vendor as OHCI 1.1 or OHCI 1.0
>> compliant chip.  The latter basically means that dual-buffer IR DMA is
>> disabled, and only packet-per-buffer and buffer-fill remain as options
>> for IR DMA.  _Why_ anybody would disable this feature is beyond me.
>> Apple does.  I assume it is an oversight of the board makers.
> 
> I see. I'll find this out I guess, I'm going to order a board for
> testing. Is 1.0 == 1394 and 1.1 == 1394a ? It's marketed as 1394a so
> hopefully.. :)

Hard to say.  OHCI 1.0 has been released in 1997, so before IEEE 
1394a-2000.  OHCI contains only specifications regarding the link layer 
(and partially transaction layer and bus management layer), while the 
IEEE 1394a-2000 amendment affects all layers, including the physical 
layer.  The FW323 OTOH is an integrated link and phy chip.  I have no 
idea whether its OHCI 1.0 vs. OHCI 1.1 configurability only affects its 
link or also its phy.

I actually have a Mac mini with FW323, dumbed down by Apple to OHCI 1.0, 
but I have no idea how to verify whether it supports all 1394a phy 
features.  I would be mildly surprised though if it didn't.

Besides, I am not aware of the full extent of the changes in the OHCI 
specification from 1.0 to 1.1.  Somebody would have to do a page-by-page 
comparison of the specs to find out.  Unless somebody reads here who was 
involved in the 1.1 update or knows someone who was.

[...jumper cables...]
>> The question remains how much thought was put into the design of
>> the board + cable assembly and to what extent it was tested for
>> compliance.
> 
> What testing procedures are there that I could press the vendor for?
> 
> I expect Global American to only be a reseller type company. They
> probably don't even know who the ODM is.

The 1394 Trade Association (1394ta.org) provides several specifications 
for test procedures (for OHCI controllers, for cables and connectors, 
and for other types of devices).  They also have a compliance logo 
program; but it seems not many hardware designers/manufacturers aim for 
it.  Anyway, you get the board and breakout cables from a single vendor 
and he claims 1394a conformance, so this is different from cheap PC 
cases with 1394 jumper cables in them but no claim of 1394 conformance 
or even a FireWire logo anywhere on the box.
-- 
Stefan Richter
-=====-==--- =--- --==-
http://arcgraph.de/sr/



