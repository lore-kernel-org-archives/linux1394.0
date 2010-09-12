Subject: Re: Firewire-net failures
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4C8C9A7B.5080909@s5r6.in-berlin.de>
References: <1284005037.3214.6.camel@maxim-laptop>
	<1284247744.15838.2.camel@maxim-laptop>
	<4C8C9A7B.5080909@s5r6.in-berlin.de>
Date: Sun, 12 Sep 2010 11:36:03 +0200
Message-ID: <1284284163.2928.5.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2010-09-12 at 11:16 +0200, Stefan Richter wrote: 
> Maxim Levitsky wrote:
> > On Thu, 2010-09-09 at 07:03 +0300, Maxim Levitsky wrote: 
> >> Hi,
> >>
> >> I recently enabled new firewire stack, and I am lucky enough to have two
> >> systems with firewire ports.
> >>
> >> However, the firwire-net randomly oopses the system with random memory
> >> corruption
> >>
> >> Like that:
> >>
> >> 3>[  215.660034] firewire_net: fwnet_write_complete: failed: 11
> >> <3>[  217.750035] firewire_net: fwnet_write_complete: failed: 11
> >> <3>[  223.870805] BUG: using smp_processor_id() in preemptible [00000000] code: gconfd-2/2341
> [...]
> > Any pointers?
> 
> We have another firewire-net bug open which may or may not be related:
> https://bugzilla.kernel.org/show_bug.cgi?id=15077
> "firewire-net: panic in prio_tree_left (was in fwnet_write_complete)"
> 
> https://bugzilla.kernel.org/attachment.cgi?id=24691 contains the current crash
> log from the reporter.  Note how a
> 
>    firewire_net: fwnet_write_complete: failed: 11
> 
> is mixed into the kernel log when it crashed.
> 
> When I last tested firewire-net myself, it worked for a workload like
> transferring a huge file with an ftp command line client or with scp, but it
> crashed soon when I used KDE's file manager dolphin as FTP client.  (The box
> with the client died as in http://lkml.org/lkml/2010/1/18/488 --- alas I did
> not capture whether this was preceded by firewire_net messages like the one
> above.  Th eother box in that crash ran eth1394, not firewire-net.)
> 
> Given the "fwnet_write_complete: failed: 11", 11 meaning 0x11 =
> RCODE_CANCELLED, this might perhaps be related with a bug in firewire-ohci or
> between firewire-ohci and firewire-core that was triggered by a firewire cdev
> userland client:
> https://bugzilla.kernel.org/show_bug.cgi?id=18292
> "Multiple Requests and Kernel GPFs (descriptor buffer corruption in AT context)"

Thanks!
I will try these patches.
Note that on my system cable connection isn't very stable due to that
damn mini connector.
I have to let the cable hang and bend because of gravity, and therefore
apply downward pressure on the connector  to make connection reliable.
Currently as I do that, I have very stable connection with old stack.
The connection is 100 Mbit/s and after some time it drops to 40 Mbit/s.
While connector is the suspect, still do you have an idea why?

In the future I plan to use the FW connection for kernel debugging. I
also plan to cleanup the kgdboc and make it work with new stack, and ask
for a merge upstream.

Best regards,
Maxim Levitsky





