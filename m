Message-ID: <4C8CA623.10606@s5r6.in-berlin.de>
Date: Sun, 12 Sep 2010 12:06:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire-net failures
References: <1284005037.3214.6.camel@maxim-laptop>	
	<1284247744.15838.2.camel@maxim-laptop>	
	<4C8C9A7B.5080909@s5r6.in-berlin.de>
	<1284284163.2928.5.camel@maxim-laptop>
In-Reply-To: <1284284163.2928.5.camel@maxim-laptop>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> On Sun, 2010-09-12 at 11:16 +0200, Stefan Richter wrote: 
>> We have another firewire-net bug open which may or may not be related:
>> https://bugzilla.kernel.org/show_bug.cgi?id=15077
>> "firewire-net: panic in prio_tree_left (was in fwnet_write_complete)"
[...]
>> Given the "fwnet_write_complete: failed: 11", 11 meaning 0x11 =
>> RCODE_CANCELLED, this might perhaps be related with a bug in firewire-ohci or
>> between firewire-ohci and firewire-core that was triggered by a firewire cdev
>> userland client:
>> https://bugzilla.kernel.org/show_bug.cgi?id=18292
>> "Multiple Requests and Kernel GPFs (descriptor buffer corruption in AT context)"
> 
> Thanks!
> I will try these patches.

There are no pending patches; the fix from the first half of bug 15077 has
been released in 2.6.33.  2.6.36-rc3 is current; linux1394-2.6.git currently
contains only a single update that does not influence firewire-net in
particular and asynchronous I/O in general.

> Note that on my system cable connection isn't very stable due to that
> damn mini connector.
> I have to let the cable hang and bend because of gravity, and therefore
> apply downward pressure on the connector  to make connection reliable.
> Currently as I do that, I have very stable connection with old stack.
> The connection is 100 Mbit/s and after some time it drops to 40 Mbit/s.
> While connector is the suspect, still do you have an idea why?

I think I might have seen such throughput drops with eth1394 too.  There was a
brief period where I looked into some eth1394 problems but I never went
through to fully stabilize it, let alone optimize it.  firewire-net, being
something like a reimplementation of eth1394 on top of firewire-core, still
requires stabilization too, which is why there is an "experimental"
qualification in capital letters in the kernel configurator...

However, this memory corruption could also come from firewire-ohci,
firewire-net possibly being innocent in this instance.

The flaky 4-pin connector would be involved if you got bus resets or/and
transaction failure with RCODE_DATA_ERROR (rcode 0x5) or similar transport
failures.  You can monitor for bus resets e.g. with the tool firecontrol; for
this purpose just needs to sit in a console.  There is also the debug logging
feature of firewire-ohci that can log transaction subaction events, self ID
complete events (that normally follow after bus resets; firecontrol's bus
reset logging is actually also only self ID complete event logging), or
logging of each and every interrupt event --- but either one of transaction
subaction logging alias AT/AR event logging or interrupt logging is going to
cause far too much logging traffic to be useful for firewire-net debugging.

> In the future I plan to use the FW connection for kernel debugging. I
> also plan to cleanup the kgdboc and make it work with new stack, and ask
> for a merge upstream.

Incidentally, the use case of the reporter of bug 18292 is forensics over
FireWire, though with remote nodes running other OSs than Linux too.
-- 
Stefan Richter
-=====-==-=- =--= -==--
http://arcgraph.de/sr/



