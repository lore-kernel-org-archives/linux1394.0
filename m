Message-Id: <200308041931.h74JViIe009505@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2, multiple hosts and logging out.
In-Reply-To: <20030803140633.GK23351@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 12:33:12 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  3 Aug, Ben Collins wrote:
> On Sun, Aug 03, 2003 at 01:46:30PM +0100, Sam Clegg wrote:
>> On Thu, Jul 17, 2003 at 08:25:30PM +0100, Sam Clegg wrote:
>> > ipod likes to be logged out before its disconnect I haven't found
>> > a way to do it without unloading sbp2.

I wonder if there is another application for a selective logout
at runtime. Perhaps a network of >1 hosts and >=1 SBP-2 targets
where one wants to use the target from one or another host
alternatively without disjoining the network. This case could be
interesting when eth1394 comes into productive use. But it also
requires a login trigger as well as the logout trigger.

>> Anyone know if logging in/out without module load/unload is going to 
>> be an option?  [...]
> 
> I'll get to it.

How should the sbp2 driver receive the trigger message? Should it
read it from the sysfs interface?

I think it should be somehow implemented in a consistent manner
across all hotpluggable buses. Usb-storage comes to mind, but
also think about the already existing "software eject/insert" of
the PCMCIA and CardBus subsystem.
-- 
Stefan Richter
-=====-=--== =--- --=--
http://arcgraph.de/sr/




