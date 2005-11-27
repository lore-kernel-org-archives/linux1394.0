Message-ID: <438A4476.9010601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost>
In-Reply-To: <20051127171731.GA2899@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 15:45:09 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> On Sun, Nov 27, 2005 at 03:47:10PM +0100, Stefan Richter wrote:
...
>> could you generate an "excessive debug" log under 2.6.14.x for a 
>> failing session?
> 
> Yes, I can. But does it mean my email telling about my old "excessive
> debug" log from Nov 15 did not reach you?:

Ah, I checked back in the list archive and there it is. I vaguely 
remember to have seen this post, probably from a different net access. 
Sorry, I must have messed my mailboxes up.

...
> http://wolfgangpfeiffer.com/kern.log.2.6.14-1.untouched.txt
> 
> The log is from the moment this "untouched" 2.6.14.1 is booted with
> IRM not being disabled, as it seems:
> ------------------------------------------------------
> 
> (I removed the pointed brackets ("<>") in the "quote" above around the URL
> this time, hoping the URL will show up on the archived thread this time ..
> 
> http://sourceforge.net/mailarchive/forum.php?thread_id=8964383&forum_id=5389

Here is a list archive without such bug:
http://marc.theaimsgroup.com/?l=linux1394-devel
http://marc.theaimsgroup.com/?l=linux1394-user

Now to your logs. There are three PHYs, obviously the PC, the disk, and 
a hub.

kern.log.2.6.14-1.untouched.txt, i.e. when the PC boots with hub and 
disk connected:
  - The hub is the root node but not cycle master capable.
  - The PC tries to read the CMC field of the hub's bus info block but
    that fails with evt_missing_ack because the hub does not have an
    active link layer controller, as indicated by the hub's selfID. So
    the PC sets its root holdoff bit, resets the bus, and becomes root
    node.
  - The PC tries to read the disk's config ROM. It tries at the first
    quadlet of the ROM for three times. Each request is ack'ed by the
    disk with ack_pending, i.e. "The destination node has successfully
    accepted the packet. ... a response subaction should follow at a
    later time."
  - There is never any response from the disk logged.

kern.log.2.6.14-1.untouched.system.already.running.txt
  - It seems at 18:06:47 the PC is unplugged from the bus, and at
    18:14:44 it is plugged back in into the bus which was then formed
    by the hub and the disk. Anyway, the PC becomes root node.
  - The same again: When trying to read the disk's ROM, the PC receives
    3 times ack_pending but there is no response logged.

kern.log.with.disabled.irm.txt
  - This log seems to start after ieee1394 is finished with the disk,
    sbp2 was bound to it and is happily accessing it. The interesting
    part of the log is when the drivers are apparently unloaded at
    18:19:52 and reloaded at 18:29:25.
  - Drivers start without anything connected.
  - Hub and disk join at 18:29:00, PC is already root node.
  - PC tries to read the disk's config ROM. Each request is ack'ed with
    ack_pending, but this time there are responses following immediately
    after each read request.

kern.log.20051115.from.2.6.14.1-ieee1394-patch-reversed.txt, i.e. the 
old behaviour of nodemgr like until and including Linux 2.6.13:
  - The log starts obviously while already in normal SBP-2 traffic, i.e.
    after nodemgr has done its thing.

One difference between the first two logs (failure) to the 3rd (success) 
is that, because IRM is enabled, there is a broadcast write request to 
the BROADCAST_CHANNEL register of all nodes (IEEE 1394a clause 8.4.2.3) 
and there is a PHY config packet sent which switches the local PHY's 
root hold-off bit on and the remote PHY's root hold-off bits out --- 
both right before the Linux 2.6.14 nodemgr begins to attempt to read the 
disk's config ROM.

Wolfgang, could you do me another favor? Take the original sources of 
Linux 2.6.14.x, open the file drivers/ieee1394/nodemgr.c in an editor, 
go to the function nodemgr_do_irm_duties, enclose the lines
> 	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> 		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> 		   &bc, sizeof(quadlet_t));
in comment signs:
> /*	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> 		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> 		   &bc, sizeof(quadlet_t));
> */
and recompile and reload the modules without the disable_irm parameter. 
I think another debug log after this modification is not necessary, I 
would only like to know if the disk is recognized then.

If this does not succeed, take the hpsb_write call out of comments again 
and replace the line
> 			hpsb_send_phy_config(host, root_node, -1);
shortly below in the same function by a single ; (semicolon) and see if 
that lets nodemgr recognize the disk.

BTW, what is the manufacturer and model of the disk enclosure? Do you 
know what chips are in there?

Thanks a lot so far,
-- 
Stefan Richter
-=====-=-=-= =-== ===--
http://arcgraph.de/sr/



