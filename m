From: Bill Fink <billfink@mindspring.com>
Subject: Re: eth1394 goes down a lot
Message-Id: <20030206182900.7e0d726b.billfink@mindspring.com>
In-Reply-To: <20030206164519.GE523@phunnypharm.org>
References: <F467qzdqWZ5xIK8Vs4z00011c48@hotmail.com>
	<20030206072628.GD523@phunnypharm.org>
	<3E423D5F.3AEFB24F@emt.iis.fhg.de>
	<20030206164519.GE523@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 15:30:04 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: dga@emt.iis.fhg.de, Linux1394-devel@lists.sourceforge.net

On Thu, 6 Feb 2003, Ben Collins wrote:

> On Thu, Feb 06, 2003 at 11:47:59AM +0100, Joachim Deguara wrote:
> > I get the same problems when using the trunk driver.  I want to debug it
> > but it seams like an odd thing to debug.  As I have noticed it goes down
> > after a stretch of idleness (meaning an hour of no use and one has to
> > take it down and bring back up again). Ben, how would you suggest to
> > debug such a problem? Its no program thats crashing it, ...its nothing
> > that crashes it.
> 
> I suggest network sniffing when it "goes down" to see what is going on
> between them. When I wrote the driver, it seemed to have problems with
> arp disappearing, and one side or the other would never reply or would
> not accept a reply to refresh arp.

As a crude workaround, you could have a script to ping one machine
from the other to keep the arp cache alive, and to see if that is
sufficient to keep eth1394 alive.  You could also have the script
do the "ifdown ethX", "rmmod eth1394", "modprobe eth1394", "ifup ethX",
if it discovered that the pings were failing for an extended period.
It would be good to log when it did this to get an idea how often
it happened, and whether it was on a regular or irregular time interval.

						-Bill



