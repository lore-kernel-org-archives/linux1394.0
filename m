Subject: Re: best snv stack version for a 2.4.25 kernel?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200403251950.i2PJo8in013234@einhorn.in-berlin.de>
References: <200403251950.i2PJo8in013234@einhorn.in-berlin.de>
Message-Id: <1080250745.5998.48.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 13:40:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

What Erik's patch does is essentially disable the setting of the root
node by the IRM when there is no Bus Manager.  By comparing it to 0x3f,
you guarantee that the condition will always fail.  Might as well change
the if () statement to if (0).

One thing I just noticed in the Linux 1394 code is that it doesn't even
set host->busmgr_id if there is a node on the bus that has its BMC bit
set in the bus info block.  If a node that is bus manager capable is
attached, the Linux 1394 code will do the wrong thing.

Erik,
Could you try the patch below without the busmgr_id work around and see
if it fixes the problem you've been having?

Index: nodemgr.c
===================================================================
--- nodemgr.c   (revision 1193)
+++ nodemgr.c   (working copy)
@@ -1156,6 +1156,9 @@
        else
                nodemgr_update_node(ne, buffer[2], hi, nodeid, generation);
  
+       if (ne->busopt.bmc)
+               host->busmgr_id = nodeid;
+
        return;
 }


On Thu, 2004-03-25 at 11:53, Stefan Richter wrote:
> On 24 Mar, Erik Andersen wrote:
> > This next patch is technically wrong, but without it coldplug
> > does not work properly for me with some 1394 cards:
> > http://www.codepoet.org/kernel/008-ieee1394-fix.bz2
> 
> Which changes this in nodemgr.c:
> @@ -1236,7 +1236,7 @@
>         /* If there is no bus manager then we should set the root node's
>          * force_root bit to promote bus stability per the 1394
>          * spec. (8.4.2.6) */
> -       if (host->busmgr_id == 0xffff && host->node_count > 1)
> +       if (host->busmgr_id == 0x3f && host->node_count > 1)
>         {
>                 u16 root_node = host->node_count - 1;
>                 struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
> 
> What about this variant?
> 	if (NODEID_TO_NODE(host->busmgr_id) == 63 && host->node_count > 1)

Based on what I wrote above, it won't "fix" what Erik is trying to work
around.  In fact, it'll work as if that patch weren't there.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





