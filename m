Message-Id: <200403261927.i2QJRWRo030617@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: finding the busmgr
In-Reply-To: <1080259111.5998.86.camel@stevek.sncorp.intranet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 11:28:16 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 25 Mar, Steve Kinneberg wrote:
> The IRM functionality, on the other hand, does need to
> know that there is _a_ bus manager on the bus so that it can defer
> authority of certain actions to the bus manager.  The code, as it
> currently stands, is both functionally and cosmetically incorrect.  The
> patch in my previous message should fix the functionality problem but

[The patch simply looked for BMC nodes.]

> only alter the cosmetic problem.  (The cosmetic problem is the bus
> manager id listed in /proc/bus/ieee1394/devices.)

It is not an ultimate fix for the functional problem. Even if one
or more nodes with set BMC flag are connected, there may still be
no bus manager... ;-)

By the way, the nodemgr_do_irm_duties() is not complete. The spec
says that not only the force_root bit of a more capable node
shall be set (and a reset forced) if necessary; or the force_root
bit of a CMC root node shall be set. It also says that the
force_root bit of all other nodes shall be cleared by the BM or,
if there is none, by the IRM.

IOW this is currently incorrect:
- The nodemgr fails to detect the presence of a BM and therefore
  might perform management duties concurrently to a BM. This is
  only a problem when the Linux node became IRM and another node
  chose to become bus manager.
- The clauses 8.4.2.6 and 8.4.2.6a are not completely
  implemented, which might lead to less effective promotion of
  bus stability over resets.

Or did somebody leave the clearing of force_root bits on other
nodes out deliberately and purposefully?

> There's not a whole lot of code that uses busmgr_id.  Right now it is
> set to -1 after a bus reset, is looked at by one part of the IRM code,
> and printed when /proc/bus/ieee1394/devices is read.

Yes, fortunately there is not much about this. But these are all
dummy-ops however.

I think what is needed is to wait a certain interval after a bus
reset, then look if a node became BM in the mean time (and look
at the correct place: in the CSR of the IRM), then perform BM/IRM
duties if we are IRM and no BM is present.

The interval could be determined by looking how fast typical BMC
stacks become BM on reasonably large networks. I guess such
stacks include newer MS Windows products and Darwin a.k.a. OSX.
(I have none of them here myself at the moment.) The interval
could be something like 1000ms, maybe less.
-- 
Stefan Richter
-=====-=-=-- --== ==-=-
http://arcgraph.de/sr/




