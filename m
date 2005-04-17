Message-ID: <426237C9.7030900@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de>
In-Reply-To: <4257C68E.7010908@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 17 03:18:42 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Arne Caspari wrote:
> "Running dma failed because Node ID is not valid"
> 
> This happens only, when I perform the following actions:
> 
> 1.) Power up the system
> 2.) Connect the device to the system and power it externally.
> 3.) Power down the system and remove the power cable and keep the 
> external device powered
> 4.) wait at least 10 seconds
> 5.) Replug power cable and power up system
> 
> After that, the devices are not accessible. 'gscanbus' hangs forever if 
> it is started in this situation and can not be killed. The devices stay 
> inaccessible no matter if I reboot or power down the system and start it 
> again. But when I remove the firewire cable and replug it, firewire 
> works as normal!
> 
> Since this system is used in an unmaintained Kiosk system, it is 
> important to power up reliably.
> 
> I tried to unload/reload the modules and also to generate bus-resets 
> with libraw1394 but no success.

Another thought. The iDValid bit should be set as soon as the tree ID 
phase is over, i.e. after a bus reset/ power reset, just before a selfID 
complete event. I don't know whether our code would access the node ID 
register before tree identification was completed and would then become 
unable to serve self ID complete interrupts. That would of course be a bug.

But if it is a hardware bug of the Saintsong Latte and you must use the 
Saintsong, would it help to power up the DFG/1394 a little later than 
the Saintsong? There are power terminals available which switch their 
ports on one after another, for example if too much startup current has 
to be avoided or in order to power up a computer later than its peripherals.

Or would it help if you put a repeater or hub between PC and DFG/1394? 
(You could first try with a FireWire disk or perhaps even another PC if 
you don't have access to a repeater or hub.)
-- 
Stefan Richter
-=====-=-=-= -=-- =---=
http://arcgraph.de/sr/



