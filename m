Subject: Re: finding the busmgr (was Re: best snv stack version for a
	2.4.25 kernel?)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200403252252.i2PMqer5013605@einhorn.in-berlin.de>
References: <200403252252.i2PMqer5013605@einhorn.in-berlin.de>
Message-Id: <1080259111.5998.86.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 16:00:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, andersen@codepoet.org

On Thu, 2004-03-25 at 14:55, Stefan Richter wrote:
> On 25 Mar, Steve Kinneberg wrote:
> > One thing I just noticed in the Linux 1394 code is that it doesn't even
> > set host->busmgr_id if there is a node on the bus that has its BMC bit
> > set in the bus info block.
> 
> Well, I assume host->busmgr_id should display the id of the bus
> manager... Note that a node that has BMC set is not necessarily
> bus manager. In fact, several nodes could have BMC set.

You are correct.  However, the kernel Linux 1394 code doesn't really
care which node is bus manager (at least until it becomes bus manager
capable itself).  The IRM functionality, on the other hand, does need to
know that there is _a_ bus manager on the bus so that it can defer
authority of certain actions to the bus manager.  The code, as it
currently stands, is both functionally and cosmetically incorrect.  The
patch in my previous message should fix the functionality problem but
only alter the cosmetic problem.  (The cosmetic problem is the bus
manager id listed in /proc/bus/ieee1394/devices.)

> 
> A node becomes bus manager through a lock transaction (compare
> and swap) on the BUS_MANAGER_ID register of the IRM. This may
> happen at an indeterminate point in time. (An ex bus manager who
> wants to regain his role must try this within 125ms after a
> reset, all other bus mgr contenders may try after these 125ms.)
> 
> If some application, e.g. nodemgr, wants to find out who the bus
> manager is, it has to perform a read operation on the IRM's
> BUS_MANAGER_ID CSRegister. I don't see this register mapped to
> the host->busmgr_id variable. It looks to me as if all the code
> around host->busmgr_id is just dead wood.

There's not a whole lot of code that uses busmgr_id.  Right now it is
set to -1 after a bus reset, is looked at by one part of the IRM code,
and printed when /proc/bus/ieee1394/devices is read.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





