Message-ID: <438D652F.1060603@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org>
In-Reply-To: <20051113235642.37d64de1.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 00:41:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>

Andrew Morton wrote on 2005-11-14:
> Begin forwarded message:
> 
> Date: Sun, 13 Nov 2005 19:14:01 +0100
> From: Wolfgang Pfeiffer <roto@gmx.net>
> To: linux-kernel@vger.kernel.org
> Cc: debian-powerpc@lists.debian.org
> Subject: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe ieee1394 disable_irm=1"
...
> Without the mentioned workaround: Firewire dead-ends on 2.6.14.1.
> 
> Works as expected on 2.6.12 without extra params for "modprobe ieee1394"
...

After extensive debug help from Wolfgang (and me losing his mails), it 
turned out that his disk's link layer controller hung up if it received 
a write request to Broadcast_Channel (standard procedure per IEEE 
1394a-2000 8.4.2.3) before a read request to Bus_Info_Block. That order 
was changed in 2.6.14 to move bus resets before ROM reads, thus to 
accomodate many other devices. I propose to

  - split nodemgr_do_irm_duties into (a) the CMC root node check and
    root holdoff flag stuff *before* bus info blocks are read, and (b)
    the announcement of broadcast channel and validity bit *after* bus
    info blocks were read,

  - in addition, don't broadcast-write the broadcast channel but rather
    write it individually to each isochronous capable node, but *not* to
    async-only nodes like most SBP-2 devices.

I will submit a patch via linux1394-devel soon.
-- 
Stefan Richter
-=====-=-=-= =-== ====-
http://arcgraph.de/sr/



