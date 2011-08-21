Date: Sun, 21 Aug 2011 23:09:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC  support for TSB41BA3D
Message-ID: <20110821230944.40a8beea@stein>
In-Reply-To: <4E514CE9.1070606@gatzka.org>
References: <4E514CE9.1070606@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Aug 21 Stephan Gatzka wrote:
> I've implemented (more or less a proof of concept) the support for the 
> TI phy TSB41BA3D. Unfortunately, this phy has a bug at least in 
> combination with the TI LLC TSB82AA2B. The selfid coming from the 
> locally connected phy is not propagated into the selfid buffer of the 
> OHCI (see http://www.ti.com/litv/pdf/sllz059 for details).
> 
> So the main idea is to construct the selfid packet(s) and put them into 
> the selfid buffer if they are not present.
> 
> The main question is if I should implement it as quirk for the TSB82AA2B 
> (because if you read the errata sheet carefully, it is more the 
> TSB82AA2B that does not behave correctly), or if the check for the 
> missing selfid is done in any case.
> 
> I see no real disadvantage to check after every bus reset for the 
> probably missing selfid(s) so I would go for it, but I want to hear your 
> comments first.

Since only TSB82AA2 is documented as being affected, and what's more, all
cards in existence that feature a TSB41BA3D as the local phy (IOW directly
attached to the link) also feature a TSB82AA2 link, please make it a
TSB82AA2 specific quirk bit.  If anybody later discovers a card with a
different link but the same problem (but that will never ever happen), it
will be most trivial to add a quirk table entry for that link too.

Later in firewire-ohci's PCI probe, if this link-specific quirk flag was
set, read the PHY's vendor & product IDs.  If you detect 0x080028 /
0x833005, set another flag.  Make everything of the quirk handling in the
self-ID-complete handler conditional on that second flag.

By the way, I'm curios:  Is there *anything* at all that these obscure
TSB82AA2 + TSB41BA3 cards can do that any readily available S800 card
cannot do?
-- 
Stefan Richter
-=====-==-== =--- =-=-=
http://arcgraph.de/sr/



