Message-ID: <428618EF.6020002@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: concurrency in node mgmt/ bus mgmt (was Re: bus reset after adding
 host)
References: <200505111008.j4BA8jp00175@netlx014.civ.utwente.nl> <42827ECE.5070408@s5r6.in-berlin.de>
In-Reply-To: <42827ECE.5070408@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 14 08:28:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> A short reset is scheduled (i.e. submitted as delayed work to a 
> workqueue) whenever the config ROM was modified. This includes the 
> initial creation of the ROM as far as I understand.

Apropos. There is room for further sophistication: Maybe the two "long 
reset force root" resets by nodemgr's CMC and IRM checks could be 
coordinated with the workqueued "short" resets for ROM changes. On first 
thought, nodemgr should cancel pending delayed resets.

Furthermore, how about pushing nodemgr's device probing into a 
workqueue? This could make device updates happening faster. Dave Cinege 
pointed out some time ago that at least the order of execution of device 
updates and device probes should be optimized: Perform all updates of 
old devices before probing any new devices. Something complex like a 
workqueue is of course not really necessary for this.

A more thorough and even more complex approach would be to spawn a 
thread for each probe. This would bring more timing flexibility to node 
management and bus management, helping us to address compliance issues 
(compliance to the SBP-2 spec in particular, and "compliance to the real 
world"). It would also be a good basis to add more bus management 
features. I mentioned before that I have been thinking about it for a 
while but was not yet able to start experiments.

However, nodemgr will perhaps get more concurrency for free at at some 
point: http://www.kroah.com/log/2005/02/16/#todo
-- 
Stefan Richter
-=====-=-=-= -=-= -===-
http://arcgraph.de/sr/



