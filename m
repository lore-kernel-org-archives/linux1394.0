Message-Id: <200403252252.i2PMqer5013605@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: finding the busmgr (was Re: best snv stack version for a 2.4.25
 kernel?)
In-Reply-To: <1080250745.5998.48.camel@stevek.sncorp.intranet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 14:54:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: andersen@codepoet.org, kinnebergsteve@acmsystems.com

On 25 Mar, Steve Kinneberg wrote:
> One thing I just noticed in the Linux 1394 code is that it doesn't even
> set host->busmgr_id if there is a node on the bus that has its BMC bit
> set in the bus info block.

Well, I assume host->busmgr_id should display the id of the bus
manager... Note that a node that has BMC set is not necessarily
bus manager. In fact, several nodes could have BMC set.

A node becomes bus manager through a lock transaction (compare
and swap) on the BUS_MANAGER_ID register of the IRM. This may
happen at an indeterminate point in time. (An ex bus manager who
wants to regain his role must try this within 125ms after a
reset, all other bus mgr contenders may try after these 125ms.)

If some application, e.g. nodemgr, wants to find out who the bus
manager is, it has to perform a read operation on the IRM's
BUS_MANAGER_ID CSRegister. I don't see this register mapped to
the host->busmgr_id variable. It looks to me as if all the code
around host->busmgr_id is just dead wood.
-- 
Stefan Richter
-=====-=-=-- --== ==--=
http://arcgraph.de/sr/




