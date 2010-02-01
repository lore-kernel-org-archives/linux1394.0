Message-ID: <4B667761.10904@s5r6.in-berlin.de>
Date: Mon, 01 Feb 2010 07:40:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire_core: giving up on config rom for node id ffc1
References: <1998963037.20100130151128@gmail.com>	<4B657E74.6030203@s5r6.in-berlin.de>
	<20100201043145.8030.qmail@stuge.se>
In-Reply-To: <20100201043145.8030.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: basinilya@gmail.com, peter@stuge.se

Peter Stuge wrote:
> Stefan Richter wrote:
>>   2. Linux' firewire-core reads the first 5 quadlets at the lowest
>>      possible speed (S100, logged as "spd 0")
> ..
>>      the rest of the remote node's config ROM at this maximum
>>      possible speed.  Here: S400.
> ..
>> In either case, there is ultimately nothing that firewire-core
>> could do to effectively work around it.
> 
> Try a lower speed also for later reads?
> 
> Or introduce a delay whenever speed switches?

S400 is the speed that is nominally supported by the two PHYs and links
that we are looking at here.  (And the cable supports it too or is not
fully IEEE 1394 compliant.)  If the software transaction layer decreases
its speed below that nominal speed and/or puts delays between
transactions because hardware does not support the nominal speed
reliably, more transactions may get through but the system would still
not be reliable.  That's what I intended to imply with cannot
"effectively" work around it. :-)

Ilya,
you could edit drivers/firewire/core-device.c and replace

	if ((rom[2] & 0x7) < device->max_speed ||
	    device->max_speed == SCODE_BETA ||
	    device->card->beta_repeaters_present) {
by
	if (1) {

in read_bus_info_block() and add an

	if (device->max_speed < device->node->max_speed)
		fw_notify("Node %d: probed speed %d\n",
			  device->node_id, device->max_speed);

right after that if (1) {...} block and see whether that lets you use
this equipment in failure cases without reboot but at a lower speed.

(As noted in my other mail, it could also be a bug of the remote
controller rather than a speed issue.)
-- 
Stefan Richter
-=====-==-=- --=- ----=
http://arcgraph.de/sr/



