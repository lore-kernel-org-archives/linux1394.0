Message-ID: <42538A52.5060501@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Proposed debugging changes
References: <20050405203445.GX1111@conscoop.ottawa.on.ca> <20050406005728.07bc6c7f.billfink@mindspring.com>
In-Reply-To: <20050406005728.07bc6c7f.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 00:06:34 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Bill Fink wrote:
> On Tue, 5 Apr 2005, Jody McIntyre wrote:
>>I would like to change the way debugging is implemented in ieee1394, to
>>allow runtime control and more fine-grained control of what is printed.

Looks good.

...
> If you go with the above, how about merging the ohci1394 and pcilynx
> cases to save some bits for other future use.

Yes, I also think the low-level debug options could be merged. Although 
I could imagine that _certain_ people actually have OHCI and PCILynx 
cards in the same machine and want to debug only one of the drivers.

(The high-level drivers' debug flags can obviously not be merged in a 
consistent manner.)

> Actually I think it would be better to have separate debug control for
> each driver rather than a messy bitmask, something along the lines of:
> 
> 	/sys/bus/pci/drivers/ohci1394/debug
> 	/sys/bus/pci/drivers/pcilynx/debug
> 	/sys/bus/ieee1394/debug				[for core/nodemgr]
> 	/sys/bus/ieee1394/drivers/raw1394/debug
...

I am not sure that this is more practical than a central point to inject 
the debug options (and to set the compile-time default). You would still 
have to deal with bitmasks in the separate debug variables unless you 
are going to implement complicated sysfs human-machine interfaces (and 
add more than a dozen options to the kernel build system). 1394 driver 
debugging involves mental processing of hex dumps at some point anyway.
-- 
Stefan Richter
-=====-=-=-= -=-- --==-
http://arcgraph.de/sr/



