Date: Sun, 28 Aug 2011 12:08:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC  support for TSB41BA3D
Message-ID: <20110828120823.3d1b273e@stein>
In-Reply-To: <4E59D758.7070903@gatzka.org>
References: <4E514CE9.1070606@gatzka.org> <20110821230944.40a8beea@stein>
	<4E59D758.7070903@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Aug 28 Stephan Gatzka wrote:
> On Aug 21 Stefan Richter wrote:
> > Since only TSB82AA2 is documented as being affected, and what's more,
> > all cards in existence that feature a TSB41BA3D as the local phy (IOW
> > directly attached to the link) also feature a TSB82AA2 link, please
> > make it a TSB82AA2 specific quirk bit.  If anybody later discovers a
> > card with a different link but the same problem (but that will never
> > ever happen), it will be most trivial to add a quirk table entry for
> > that link too.
> 
> I currently have a FW card built in my PC that has a combination of 
> TSB12LV26 and TSB41BA3D. This combo has exactly the same problems like 
> TSB41BA3D + TSB41BA3D

I suppose you meant "like TSB82AA2 + TSB41BA3D".  Make it a general quirk
for all Texas Instruments link layers then --- though maybe not for
TSB12LV22 which is unlikely to be paired with TSB41BA3D but likely to be
paired with a very old PHY with all sorts of other unexplored quirks.

Likewise, I would rather avoid any PHY register access that we haven't
done before with any link layer not from Texas Instruments, in either
pci_probe or bus_reset_work.  The risk of regressions is IMO higher than
what is gained by out-of-the-box checking for TSB41BA3D.
-- 
Stefan Richter
-=====-==-== =--- ===--
http://arcgraph.de/sr/



