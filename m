Date: Sun, 26 Jun 2011 16:48:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire-cdev ABI: race between first get-info ioctl and bus
	reset  events
Message-ID: <20110626164821.3ba4d34c@stein>
In-Reply-To: <1309080643.11717.1467313261@webmail.messagingengine.com>
References: <20110625122757.7b838bf5@stein>
	<1309080643.11717.1467313261@webmail.messagingengine.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <cladisch@fastmail.net>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 26 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > silently discard all bus reset events that happen before the first get-info ioctl.
> 
> This would be the most correct choice, because the returned bus reset information is,
> logically, more about the current state of the bus after the reset.

Thinking out loud:

Well, a client can actually correlate bus reset events from read(2) with
those from get-info ioctl(2) in the following way:

  - In each fw_cdev_get_info ioctl(2) which is used to obtain an
    fw_cdev_event_bus_reset, change the bus_reset_closure to a value that
    differs from the ones before.
    In the very first fw_cdev_get_info ioctl, this means to change to a
    non-zero bus_reset_closure.

  - When a bus reset event is read(2), compare its closure with the
    application-specific sequence of closure values.

This or an equivalent procedure is fundamentally always required if a
client gathers fw_cdev_event_bus_reset by means of the get-info ioctl,
in addition to those gathered by read.

However, while the need for such a procedure remains necessary for the
most /general/ case, it is important to consider the most /common/ case:
Most clients need to get an fw_cdev_event_bus_reset just once with the
very first get-info ioctl.  After that they only use read to get further
reset events.

For these common type of clients, the procedure described above can and
certainly should be avoided by moving the "start reception of bus reset
events" function from open(2) to the first get-info ioctl.

Plus, any client which makes use of fw_cdev_event_bus_reset.closure as a
pointer to an actual closure object does not need to have a NULL pointer
check anymore, just to guard against this pretty unlikely race condition.

Patch TBD.  Might be worth to mark it Cc: stable@kernel.org even --- not
because this race is likely enough, but because this change of ABI
behavior can not be ABI version controlled, so it would be good to get it
into as many actively maintained kernel series as possible so that
programmers can relax and rely on the new behavior.

>> (libraw1394 happens to be unaffected; it does not use closure in bus
>> reset events.)

But libraw1394 is affected by the problem of reading bus reset events that
are older than the one from the initial get-info ioctl (and calling the
bus reset handler on these already outdated events, which can have
various results depending on the internal serialization of the libraw1394
client).
-- 
Stefan Richter
-=====-==-== -==- ==-=-
http://arcgraph.de/sr/



