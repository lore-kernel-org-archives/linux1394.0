Message-ID: <42C2F7EB.8060307@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: tree views; /proc entries
References: <da3d89879b3b5f04d34a1835fd51035f@key.net>
In-Reply-To: <da3d89879b3b5f04d34a1835fd51035f@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 12:36:19 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Travis Griggs wrote:
> There used to be this program called gscanbus. It was nice because it 
> could show the topology of the bus.  [...]
> What APIs does one use to get that information?

The ieee1394 base driver maintains a topology map in each host's CSRs. 
Gscanbus reads this map from the local node. The address and format of 
the topology map are standardized by IEEE 1394. The spec demands only 
bus manager capable nodes to provide the map. Linux, despite not 
implementing bus manager, maintains the map anyway. It's sort of a self 
ID buffer made public.

> Is this something that the driver(s) could do all by themselves with 
> /proc info.

Sure it could be implemented (under Linux 2.6 in sysfs, not procfs). But 
a command line tool in userspace would be more appropriate IMO.

> Being able to look at the ohci registers via a /proc entry when the darn 
> things appear to have hung might be very enlightening.

OK, OHCI registers can obviously not be read without help of the 
ohci1394 driver. I assume there could be leaves added to 
/sys/bus/pci/drivers/ohci1394/*/.
-- 
Stefan Richter
-=====-=-=-= -==- ===-=
http://arcgraph.de/sr/



