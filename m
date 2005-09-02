Message-ID: <43186CFD.2050609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] provide MODALIAS= enviroment variable to autoload ieee1394
 modules via udev
References: <20050902135008.GA11029@suse.de>
In-Reply-To: <20050902135008.GA11029@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep  2 08:18:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Olaf Hering <olh@suse.de>, Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@debian.org>

Olaf Hering wrote:
> https://bugzilla.novell.com/show_bug.cgi?id=103746

And there:

|> Well, I tested here and it is sometimes working if you manually load 
sbp2.
|> The problem is in my opinion that udev doesn't get any 'firewire got
|> connected' event.
|> At least udevmonitor shows nothing if you connect a firewire-HD, but
|> in /var/log/messages you can see:
|> Sep  2 11:09:02 linux kernel: ieee1394: Node changed: 0-00:1023 -> 
0-01:1023
|> Sep  2 11:09:02 linux kernel: ieee1394: Node resumed: ID:BUS[0-01:1023]
|> GUID[00050001e01ebc22]
|> Sep  2 11:09:02 linux kernel: ieee1394: The root node is not cycle 
master
|> capable; selecting a new root node and resetting...
|> Sep  2 11:09:02 linux kernel: ieee1394: Node changed: 0-01:1023 -> 
0-00:1023
|> Sep  2 11:09:02 linux kernel: ieee1394: Node changed: 0-00:1023 -> 
0-01:1023

I believe there is a bug in nodemgr's CSR caching which often (or 
always?) leads to unit directories being ignored after "The root node is 
not cycle master capable..." bus resets. I am currently (slowly) working 
on this. http://marc.theaimsgroup.com/?t=112337569700002

The phenomenon that "it is sometimes working" has a simple reason: The 
bus reset to get a CMC root node will not be performed "sometimes", 
notably if the local node is already root node.

> Providing a MODALIAS= enviroment variable with the content above will fix it.

Why? Module autoloading works beautifully via hotplug and ieee1394's 
modules map in /lib/modules/x.y.z/. It did still work in the last kernel 
that I checked, Linux 2.6.13-rc5 with original 1394 drivers as well as 
with latest sources from linux1394.org. I have hotplug scripts from 
Mandrake Linux installed. I have never seen a need for module aliases.
-- 
Stefan Richter
-=====-=-=-= =--= ---=-
http://arcgraph.de/sr/



