Message-Id: <200403270923.i2R9NOJn019786@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: finding the busmgr
In-Reply-To: <1080336274.27032.61.camel@stevek.sncorp.intranet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 27 01:24:11 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 26 Mar, Steve Kinneberg wrote:
[check for BMC flag instead of watching BM election procedure]
> If a node is not going to take the role of bus manager, then it has no
> business setting its BMC flag.  I still feel that it is sufficient for
> the IRM to simply check for the bus manager capability.  By doing the
> simple check, it prevents additional complexity creeping into the bus
> reset mechanism, and it doesn't delay other operations from resuming
> after a bus reset.

Speaking of complexity. There are some bus management functions,
especially those which are not yet implemented in Linux, that
could also be operated from userspace. A userspace daemon could
take on these functions in lieu of the kernel.

>> By the way, the nodemgr_do_irm_duties() is not complete.
[...]
>> It also says that the force_root bit of all other nodes shall be cleared
[...]
> Check the effects of the PHY Config packet in section 4.3.4.3.  You'll
> see that that if the force_root bit is set, then PHY chip whose node id
> matches the root_id field will set its force_root bit and those whose
> node id does not match will clear their force_root bit.  That way only
> one PHY packet is needed

Indeed, I forgot that.

>> IOW this is currently incorrect:
[...]
>> - The clauses 8.4.2.6 and 8.4.2.6a are not completely implemented,
[...]
> Can you identify what specifically is not yet implemented?

I meant primarily the clearing of other root holdoff bits which
is of course accomplished as you pointed out.

But this is missing:
If the root node is CMC, set the cmstr bit in its STATE_CLEAR
register. (section 8.4.2.6) --- Well, I think this is a typo in
the spec. According to section 8.5.1, STATE_SET.cmstr is of
course meant.

In other words, the BM or, in absence of a BM, the IRM is
responsible to enable the CM. A CMC root node is not
automatically becoming active CM.

>> I think what is needed is to wait a certain interval after a bus
>> reset, then look if a node became BM in the mean time
[...]
> If we were to implement this, all that would be needed is a time out of
> about 200ms.

The timeout is 625ms according to section 8.5.2.
-- 
Stefan Richter
-=====-=-=-- --== ==-==
http://arcgraph.de/sr/




