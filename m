Subject: Re: cold plugged drives and sbp2 login timeouts
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20031023195405.GA7925@codepoet.org>
References: <20031023195405.GA7925@codepoet.org>
Message-Id: <1066941869.30498.54.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 23 14:08:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I believe this patch to only be a band-aid for the symptoms your are
seeing.  By changing the line that checks if host->busmgr_id == 0xffff
to host->busmgr_id == 0x3f, you effectively cause the condition to
always fail because host->busmgr_id contains the full node id including
the bus id portion.  In other words if the Linux1394 stack were bus
manager capable and not connected to anything else, host->busmgr_id
would contain 0xffc0.

The 1394 spec indicates that the IRM is to set the force_root bit of the
root node if the root node is cycle master capable.  If the current root
node is not cycle master capable, then the IRM is to select a node that
is cycle master capable, set its force_root bit and issue a bus reset.

Basically, what I gather from your setup is that one of the hard drives
in your RAID system is the root node immediately after you plug it into
you computer.  This make sense in that you have several hard drives
connected together an one of the nodes must be root.  When you add the
PC to the bus, the incumbent root node stays root right after the
hot-plug event per the 1394 spec.  However, the SBP-2 devices don't need
isochronous communication so none of them are cycle master capable. 
Because Linux is IRM capable it must also be cycle master capable.  In
the absence of a bus manager (that's what the if statement is checking),
the IRM is to take steps to ensure that a cycle master capable node is
the root node.  That is why you see the "ieee1394: The root node is not
cycle master capable; selecting a new root node and resetting..."
message.

It may be possible that when this code executes it is causing problems
for the reset handler code, SBP-2, and/or nodemgr thread.  However, if
one of your SBP-2 devices is the root node when you plug the PC into the
bus, this reset does need to happen fairly soon so that full
capabilities of the bus are provided.



On Thu, 2003-10-23 at 12:54, Erik Andersen wrote:
> After running a number of tests, I found that this change to
> nodemgr.c is responsible for the problems I have been seeing.
> 
>     http://www.linux1394.org/viewcvs/ieee1394/trunk/nodemgr.c?r1=953&r2=967
>     "Fix sending of PHY config packet so that a proper root node gets selected."
> 
> Applying this patch, which merely reverts a line from the above
> linked change, makes everything work perfectly for me once again.
> 
> --- ieee1394/nodemgr.c~	2003-10-23 03:57:22.000000000 -0600
> +++ ieee1394/nodemgr.c	2003-10-23 04:57:40.000000000 -0600
> @@ -1237,7 +1237,7 @@
>  	/* If there is no bus manager then we should set the root node's
>  	 * force_root bit to promote bus stability per the 1394
>  	 * spec. (8.4.2.6) */
> -	if (host->busmgr_id == 0xffff && host->node_count > 1)
> +	if (host->busmgr_id == 0x3f && host->node_count > 1)
>  	{
>  		u16 root_node = host->node_count - 1;
>  		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
> 
>  -Erik
> 
> --
> Erik B. Andersen             http://codepoet-consulting.com/
> --This message was written using 73% post-consumer electrons--
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: The SF.net Donation Program.
> Do you like what SourceForge.net is doing for the Open
> Source Community?  Make a contribution, and help us add new
> features and functionality. Click here: http://sourceforge.net/donate/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




