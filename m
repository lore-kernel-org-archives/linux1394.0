From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe ieee1394 disable_irm=1"
Message-ID: <20051202000708.GE5526@conscoop.ottawa.on.ca>
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <438D652F.1060603@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  1 16:09:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>

On Wed, Nov 30, 2005 at 09:39:11AM +0100, Stefan Richter wrote:

> After extensive debug help from Wolfgang (and me losing his mails), it 
> turned out that his disk's link layer controller hung up if it received 
> a write request to Broadcast_Channel (standard procedure per IEEE 
> 1394a-2000 8.4.2.3) before a read request to Bus_Info_Block. That order 
> was changed in 2.6.14 to move bus resets before ROM reads, thus to 
> accomodate many other devices. I propose to
> 
>  - split nodemgr_do_irm_duties into (a) the CMC root node check and
>    root holdoff flag stuff *before* bus info blocks are read, and (b)
>    the announcement of broadcast channel and validity bit *after* bus
>    info blocks were read,

I'd prefer not to do this unless absolutely necessary, in case we break
something else by doing it.

>  - in addition, don't broadcast-write the broadcast channel but rather
>    write it individually to each isochronous capable node, but *not* to
>    async-only nodes like most SBP-2 devices.

We could also make sure each node implements BROADCAST_CHANNEL by doing
a read request to the register before sending the new BROADCAST_CHANNEL
(compliant nodes will have a 1 as the most significant bit; noncompliant
nodes will have a 0 or will return a read error.)  I don't know if this
is worth the effort or not.  The standard doesn't say it's necessary.

As an aside, writing BROADCAST_CHANNEL to other nodes is a "may", not a
"must" in the standard so we don't have to do it in the first place.
OSX 10.4 does not do it.  But we've been doing it all along so we may as
well continue.

Cheers,
Jody


> 
> I will submit a patch via linux1394-devel soon.
> -- 
> Stefan Richter
> -=====-=-=-= =-== ====-
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



