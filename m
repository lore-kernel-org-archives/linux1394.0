Subject: Re: finding the busmgr
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200403261927.i2QJRWRo030617@einhorn.in-berlin.de>
References: <200403261927.i2QJRWRo030617@einhorn.in-berlin.de>
Message-Id: <1080336274.27032.61.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 13:25:22 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-03-26 at 11:30, Stefan Richter wrote:
> On 25 Mar, Steve Kinneberg wrote:
> > The IRM functionality, on the other hand, does need to
> > know that there is _a_ bus manager on the bus so that it can defer
> > authority of certain actions to the bus manager.  The code, as it
> > currently stands, is both functionally and cosmetically incorrect.  The
> > patch in my previous message should fix the functionality problem but
> 
> [The patch simply looked for BMC nodes.]
> 
> > only alter the cosmetic problem.  (The cosmetic problem is the bus
> > manager id listed in /proc/bus/ieee1394/devices.)
> 
> It is not an ultimate fix for the functional problem. Even if one
> or more nodes with set BMC flag are connected, there may still be
> no bus manager... ;-)

If a node is not going to take the role of bus manager, then it has no
business setting its BMC flag.  I still feel that it is sufficient for
the IRM to simply check for the bus manager capability.  By doing the
simple check, it prevents additional complexity creeping into the bus
reset mechanism, and it doesn't delay other operations from resuming
after a bus reset.

> 
> By the way, the nodemgr_do_irm_duties() is not complete. The spec
> says that not only the force_root bit of a more capable node
> shall be set (and a reset forced) if necessary; or the force_root
> bit of a CMC root node shall be set. It also says that the
> force_root bit of all other nodes shall be cleared by the BM or,
> if there is none, by the IRM.

Check the effects of the PHY Config packet in section 4.3.4.3.  You'll
see that that if the force_root bit is set, then PHY chip whose node id
matches the root_id field will set its force_root bit and those whose
node id does not match will clear their force_root bit.  That way only
one PHY packet is needed to set the force_root bit of the desired node
and clear all the others.

> 
> IOW this is currently incorrect:
> - The nodemgr fails to detect the presence of a BM and therefore
>   might perform management duties concurrently to a BM. This is
>   only a problem when the Linux node became IRM and another node
>   chose to become bus manager.
> - The clauses 8.4.2.6 and 8.4.2.6a are not completely
>   implemented, which might lead to less effective promotion of
>   bus stability over resets.

Can you identify what specifically is not yet implemented?

> 
> Or did somebody leave the clearing of force_root bits on other
> nodes out deliberately and purposefully?

They do get cleared.  (see comment above and section 4.3.4.3)

> 
> > There's not a whole lot of code that uses busmgr_id.  Right now it is
> > set to -1 after a bus reset, is looked at by one part of the IRM code,
> > and printed when /proc/bus/ieee1394/devices is read.
> 
> Yes, fortunately there is not much about this. But these are all
> dummy-ops however.
> 
> I think what is needed is to wait a certain interval after a bus
> reset, then look if a node became BM in the mean time (and look
> at the correct place: in the CSR of the IRM), then perform BM/IRM
> duties if we are IRM and no BM is present.
> 
> The interval could be determined by looking how fast typical BMC
> stacks become BM on reasonably large networks. I guess such
> stacks include newer MS Windows products and Darwin a.k.a. OSX.
> (I have none of them here myself at the moment.) The interval
> could be something like 1000ms, maybe less.

If we were to implement this, all that would be needed is a time out of
about 200ms.  Because this only affects the Linux 1394 stack when its
the IRM and the bus manager gets to play its role by successfully
registering itself with the IRM, there is no need for the IRM to
explicitly go out and read a register.  When the BM does the
compare-and-swap lock operation with the IRM, the code will know
immediately.  The time out is only needed as a catch if there is at
least one node with the BMC bit set and none, perform the registration. 
If no node has the BMC set, then there is no need for the IRM to wait,
just do the higher responsibility duties.


-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





