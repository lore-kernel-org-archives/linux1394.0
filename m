Message-ID: <41D2C7D5.3090301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: robustness of nodemgr and sbp2 WRT bus resets
References: <200412281619.20530.dave@linkscape.net>
In-Reply-To: <200412281619.20530.dave@linkscape.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 07:06:09 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dave Cinege <dave@linkscape.net>, Ben Collins <bcollins@debian.net>

Dave Cinege wrote:
(Subject: Prolific login and Oxford 911 reconnection - Progress made)
> I lack the time to follow up on this more....but want to get this to the list  
> before I forget what the hell I actual did do.

Dave, the message did not seem to go through to linux1394-user. I take 
the liberty to quote you on linux1349-devel.

> Attached are my 'work in progress' files. A diff which I can't do right now, 
> will give you an idea what I was playing with. (Or search 'dc:')

I will try to create a diff of your files against a suitable revision 
and will post them on the list.

> Again I had 2 main problems.
> #1 Prolific would not turn up. I have fixed this by  always doing:
>   hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
>   hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
> Each time  nodemgr_host_thread() gets woken up by a reset.

The problem is similar to the one discussed at linux1394-user: "Problem 
loading SCSI Host (kernel 2.6.9)", "seagate external drive and ipod", 
and linux1394-devel: "A solution for bus resets". A suitable workaround 
there was to skip nodemgr_do_irm_duties() or to add another pause after 
bus resets of this function.

> #2 My RAID drives are on ox911 bridges, and performing a bus reset 
> (hotplugging another device) will crash the raid, as it will not reconnect to 
> the bridges, but instead re-login's.
> 
> I've made some progress in this area. To my surprise the issue mostly seems 
> not that the linux code is too fast, but to slow.  Removing the pause inside 
> of nodemgr_read_quadlet() actually allows the bridge to reconnect when a 
> device is removed from the bus (and  nodemgr_update_node() is called)
> If there is activity on the bus it's a crap shoot if it will survive. But if 
> it's silent, all seems well.

As I understood so far, nodemgr's scanning for config ROMs and 
successive callbacks into protocol drivers (here especially sbp2's login 
and reconnection routines) are all serial for a bus. Considering the 
various pauses and timeouts in nodemgr and sbp2 (whose time spans are 
mostly of empirical nature), this can take some time.

I could imagine a few countermeasures:

1. Parallelize nodemgr's scanning of nodes, and subsequently its
    callbacks into Linux 2.6's device model or 2.4's 1394 hi-level. This
    would of course render nodemgr's inner working and interaction with
    other layers even harder to trace.

2. If not parallelize nodemgr, at least optimize its serial scanning.
    Look for existing nodes with unchanged ROMs and process their
    hi-level callbacks as quickly as possible. Then take as much time as
    needed for new nodes or old nodes with changed ROM. Variant 1. seems
    more promising to me though.

3. Try to fetch config ROMs in block reads first. Only use quadlet reads
    if block reads fail. However I do not know which percentage of
    firmwares even support block reads to their ROM at all, or we might
    even crash firmwares if we request blocks.
    The number of quadlet read requests and responses and especially the
    arbitration gaps can take quite a while. This would however be less a
    problem if 1. or 2. was implemented.

4. Optimize nodemgr's IRM functions. A first, simple step would be to
    optionally disable IRM functions --- as discussed on linux1394-user
    in November. (A clean solution would require an extension of the
    Linux1394 mid/low level interface.) People who only use sbp2 (and
    eth1394?) are better off without CM and IRM.

I consider working on it but would very much appreciate any opinions and 
experiences.

> However when adding a device, this is not the case. From my testing it seems 
> like once nodemgr_create_node() is called reconnect will fail unless another 
> reset is performed. I actually implemented this to see it  working...but alas 
> that revision to nodemgr. is now an electron's memory.  : P 

The time for reconnect can be negotiated between initiator and target 
when the initiator logs in. Linux' sbp2 requests the shortest 
standardized reconnect interval, 1s. I only began to look into this 
recently with one of my devices with a TI based bridge. On very rare 
occasions, reconnection seems to fail even within this interval. The 
bridge and its firmware plays quite a role here, of course. As time 
permits, I will look how my other devices react. (I have also an OxSemi 
911 and an LSI based bridge here.)

> Still in any event when the bus is reset during activity the handling of 
> pending scsi cmd's needs to be revamped, as reconnection is no guarantee of 
> survival. 

Absolutely. And it became even worse under Linux 2.6 in my experience.

> FYI I used to run Fibre Channel under Linux 2.4.X using Qlogic HBA's. I could 
> walk up and unplug the host cable from the hub during I/O and if I didn't 
> take forever to plug it back in, all would be well. The point being, I've 
> seen 2.4's scsi layer is handle this hotpluging just fine, even if not in an 
> ideal way.
> 
> Dave

I believe sbp2 and scsi mid level agree on an ample timeout. (But I am 
only at the beginning to learn how SCSI/SBP-2 and Linux' scsi/sbp2 
work.) However if the 1394 drivers' transaction handling on one hand and 
the behaviour of SBP-2 bridge firmwares on the other hand are in 
agreement is at least doubtful.

Dave, thanks for the sbp2 and nodemgr modifications you sent to me and 
for all your observations.
-- 
Stefan Richter
-=====-=-=-- ==-- ===-=
http://arcgraph.de/sr/



