Date: Tue, 23 Aug 2011 14:31:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2.c and Unit_Characteristics / ORB_size
Message-ID: <20110823143105.2dd42bc2@stein>
In-Reply-To: <4E538C0A.4030807@bootc.net>
References: <4E538C0A.4030807@bootc.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 23 Chris Boot wrote:
> As part of this I've immersed myself in the 
> existing sbp2 initiator code, the SBP-2 spec (I have working draft Rev 4 
> - is there newer?),

There are the final revision of SBP-2, SBP-3 drafts, and the final
revision of SBP-3.  I have only looked into last openly published the SBP-2
and -3 drafts myself, although the final revisions of the specifications
are available at moderate cost.  The SBP-2 draft v4 should be entirely
sufficient for your purposes though.

> Out of 3 targets I currently own (one OXFW911 bridge, one WD My Book 1TB 
> drive, and my old PowerBook in Target Disk Mode), two specify a fetch 
> size of 8 quadlets and one of 0, so the current values in the driver are 
> fine,

A while ago I too checked this with a bunch of other targets, and it was
OK.

> but if a target were to come along with a fetch size of, say, 32 
> quadlets, we might run into trouble.

Right; mostly the danger is that the OHCI does not have access to the
trailing part of the fetch size if there is an IOMMU present.

> Has this been ignored for any reason?

Yes, it has been ignored with great deliberation for the single reason of
sheer laziness.

> Is there something I'm missing here?

At most this:
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/sbp2.c#L40
I now copied this item to
https://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-sbp2

There is a bit more to the issue; CPU data and DMA data should not be
mixed in the sbp2 struct types and should be slab-allocated separately.
-- 
Stefan Richter
-=====-==-== =--- =-===
http://arcgraph.de/sr/



