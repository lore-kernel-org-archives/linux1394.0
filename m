Message-ID: <46D3E91F.3080409@s5r6.in-berlin.de>
Date: Tue, 28 Aug 2007 11:21:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <BBAE756DD108364190F99D76BF1B410139CF92@srv-com-1-bode.bode.local>
In-Reply-To: <BBAE756DD108364190F99D76BF1B410139CF92@srv-com-1-bode.bode.local>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumergroup.com>
Cc: linux1394-devel@lists.sourceforge.net

Hänel Matthias wrote:
> Hello Stefan,
...
>> The rev 46 chips is actually called VT6306.  This is a link layer
>> controller chip without PHY chip, i.e. always comes with a PHY chip
>> (typically 3-port PHY from TI, alternatively a 2-port PHY from VIA; I
>> don't know if there are other 1394a PHY manufacturers).
> 
> Well, that's not correct. IMHO the VT6306 is a full fledged OHCI + PHY
> integrated ciruit. Unfortunetely, it's only OHCI 1.0 conform.
> 
> http://www.datasheet4u.com/download.php?id=530177

Right, I didn't pay enough attention yesterday in the evening.  The
VT6306 has an integrated 3-port PHY indeed.

...
>> The VT6307 is an
>> integrated LLC + 2-port PHY which seems to be quite popular among
>> motherboard manufacturers.
> 
> Yes, I haven't seen this chipset for quite a while as far as I know, it's been
> always used as a "onboard" chipset. 
> http://www.yuiop.co.uk/epia/stuff/VT6307.pdf
> 
> One good thing about this it's OHCI 1.1 compatible.

Strange.  Both the VT6306 and VT6307 datasheets say on page -1-:
"Compliant with 1394 Open HCI Specifications v1.0 and v1.1"

Also, both datasheets mention bit 27 of IR DMA ContextControl as
"reserved... always reads 0", not as dualBufferMode.
[page -33- and -35- of the data sheets, pages 138...139 in OHCI 1.1]

Perhaps only newer revisions of VT6307 implement dual buffer mode, or
perhaps it isn't supported at all and the OHCI 1.1 compliance claim is
not the whole truth.

...
> Beside the incompatibility to OHCI 1.1, the VT6306 is a very stable chipset.

And the integrated 3-port PHY certainly makes it a very popular choice
for manufacturers of PCI and CardBus cards.
-- 
Stefan Richter
-=====-=-=== =--- ===--
http://arcgraph.de/sr/



