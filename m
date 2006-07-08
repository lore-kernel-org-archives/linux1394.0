Message-ID: <44B026D8.8060904@s5r6.in-berlin.de>
Date: Sat, 08 Jul 2006 23:42:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: on patch "update pmac32_defconfig"
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<1152392236.11731.481.camel@grayson>
In-Reply-To: <1152392236.11731.481.camel@grayson>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

Ben Collins wrote:
> On Thu, 2006-07-06 at 15:14 +0200, Stefan Richter wrote:
[...]
>>>     - Disable eth1394, I doubt any has that hardware and it has a nasty
>>>       habit of auto loading first and skewing network device numbering 
[...]
>> The ieee1394 base driver has hardwired
>> entries for RFC 2734 capability (if configured for that) which cause
>> autoloading of eth1394 if a FireWire host adapter is present. Instead,
>> an init script or the user should load eth1394, and eth1394 should
>> insert the RFC 2734 entries into ieee1394. (If we implement that, the
>> old behaviour should stay as an option though.)
> 
> Currently it only gets loaded if another host on the bus also supports
> ip1394, right? I don't think that's an illogical thing to do.

It is also loaded if nothing else than the local host is present on the 
bus (because the local host is a node with IP-over-1394 capability).

> Blacklisting it (if that's what you really want) is the more proper
> thing to do. Forcing people to manually load the driver is not correct.

If you will, right now people are forced to manually load ohci1394 in 
order to get IEEE 1394 network interfaces. ("Manually" = by an init 
script, by a hardware probing tool, by hand, ...) Therefore, the init 
script which loads ohci1394 or any other init script (e.g. a networking 
init script) could also be made responsible to load eth1394.

> Anyone that connects two linux machines, or linux to a windows/macosx
> machine should expect that things "just work". The "Networking" UI
> should just show a firewire interface automagically, and that's what
> happens now.

I agree.

One thing we could do is to change nodemgr's bus matching routine to not 
match eth1394 on the local node. That way, eth1394 would not be loaded 
by hotplug until an _external_ IP-over-1394 capability shows up. However 
I suppose this is even further off from what people expect.

Another thing to do would be to turn CONFIG_IEEE1394_CONFIG_ROM_IP1394 
from a compile-time option to a module load option. That way there is a 
little bit more flexibility for end-users.

Anyway; the problem that Anton pointed out isn't a real one. Just don't 
base network configuration on interface enumeration alone (eth0, 
eth1...). Instead, associate configurations with MAC addresses.
-- 
Stefan Richter
-=====-=-==- -=== -=---
http://arcgraph.de/sr/



