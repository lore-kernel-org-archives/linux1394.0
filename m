Message-ID: <47D4482F.5020008@s5r6.in-berlin.de>
Date: Sun, 09 Mar 2008 21:27:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
	<47D2C1C9.3090302@s5r6.in-berlin.de>
In-Reply-To: <47D2C1C9.3090302@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> I found a hardware combination here which is "giving up on config rom" 
> all the time when I plug a certain bus powered device into a hub.  The 
> failures happen with RCODE_CANCELLED at different seemingly random ROM 
> indexes.

The device are LaCie speakers.  The hub is a Belkin 1394a 6-port 
repeater.  PC is a Mac mini, but my other PC with 1394b card and 1394a 
onboard adapter is similarly affected.

> These failures do not happen if I plug that device directly into the PC, 
> or if I unload and reload firewire-ohci.

I added printks to fw-ohci's handle_at_packet and handle_ar_packet.  The 
errors happen after sending out a read request with ack_pending, but I 
don't get a read response.  (The latter was already indicated by the 
fact that there were never "Unsolicited response" messages from fw-core.)

--> This means the issue with my setup is *not* because of
     fw_flush_transactions potentially running too early.

So I added more printks and discovered:

   - If I load firewire-ohci while everything is already connected,
     I get
       - a self ID complete event with gap count = 63 everywhere,
       - config ROM reads which succeed at first try,
       - bus manager setting gap count 7 and resetting the bus,
       - a self ID complete event with gap count = 7 everywhere.
     After that, gscanbus can read the config ROM of the speakers too.

   - If I plug the speakers in while the drivers are already loaded,
     I get
       - a self ID complete event with gap count = 63 everywhere,
       - bus manager setting gap count 7 and resetting the bus,
       - a self ID complete event with gap count = 7 everywhere,
       - a self ID complete event with gap count = 7 in the speakers
         but gap count = 63 in all other PHYs
         (this bus reset was initiated by the speakers' PHY, even
         though it neither is nor attempted to become root node),
       - config ROM read attempts which fail.

So the problem with my setup is most likely the difference between gap 
counts.

When I boot Mac OS X 10.4.11 on the Mac, then connect the speakers, then 
connect a Linux PC (bus manager code disabled on Linux) to have a look 
at OS X's gap counts.
       - Mac mini + hub: ?
       - Mac mini + hub + Linux: 63/63/63 -> 7/7/7
       - Mac mini + hub + Linux + speakers (star topology):
         63/63/63/63 (initiated by hub who grew another child) ->
         63/63/63/63 (initiated by speakers) ->
         8/8/8/8 (initiated by Mac mini)

BTW, when I plug another hub into the first hub so that the topology is 
still a star but with 5 nodes, OS X sets the gap count to 
10/10/10/10/10.  OS X probably implements table-based gap count 
optimization but doesn't count the cable hops but only the number of 
nodes, then conservatively estimates the cable hop count as node count 
minus one.

Anyway, the conclusion is that OS X is able to keep the gap count even 
across all nodes, by luck or because it has fewer bugs in its bus 
manager code then we have...
-- 
Stefan Richter
-=====-==--- --== -=--=
http://arcgraph.de/sr/



