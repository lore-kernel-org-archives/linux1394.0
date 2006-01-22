Message-ID: <43D40DAB.9000303@xs4all.nl>
From: Mark Brand <brandm@xs4all.nl>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <43D396FF.1030305@xs4all.nl> <43D3AA72.1020600@s5r6.in-berlin.de> <43D3EF45.5080002@xs4all.nl> <43D40169.7060601@s5r6.in-berlin.de>
In-Reply-To: <43D40169.7060601@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 22 14:58:02 2006
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Mark Brand wrote:
> [Argosy disk enclosure]
>> First the good news: I seem to get a connection very reliably now when I
>> plug in. Previously, with the ALI-specific patch or using the T1
>> controller most attempts ended with "Error parsing configrom". Is this
>> possible?
>
> According to your posting earlier this month on linux1394-user, you
> get the "error parsing config rom" if the ieee1394 base driver probes
> the device immediately after it was attached, but you don't get the
> error if ieee1394 first forces a bus reset because the "Current remote
> IRM is not
> 1394a-2000 compliant". http://marc.theaimsgroup.com/?t=113640889100004
>
> The ALi controller and the TI controller (or actually the PHYs that
> are attached to them) might differ slightly, making the "Current
> remote IRM..." condition more likely on the ALi card but less likely
> on the TI card.
>

What I meant was, as strange as it sounds, with the status FIFO address
patch I don't seem to get the "errror parsing config rom message"
anymore with either controller. I didn't see the error once in about
half a dozen attempts. Without this patch, I get it all the time on both
controllers when connecting the Argosy HD enclosure and connections are
made only when there is a reset. The ALI-specific patch had no
discernable effect on this behavior.

> It seems either as if the Argosy bridge needs a little more time than
> we give it if there is no IRM reset) or as if it expects a bus reset
> before delivering its ROM. To test the timeout hypothesis, you could
> increase the number of retries in linux/drivers/ieee1394/nodemgr.c,
> nodemgr_bus_read(). Change "i == 3" to something like "i == 10". To
> test the reset hypothesis, trigger a bus reset with gscanbus or
> 1394commander after an "error parsing configrom" occurred.
>
> Either way, it is unrelated to sbp2.
It sound like there must be some other factor involved that I'm failing
to consider. I really don't know anything about ieee1394 yet or the
software achitecture yet, but I'm not ruling out learning. I'm just a
dumb tester who knows how to apply patches and build. Anyway, I'll try
your suggested diagnostics and get back to you.


> --- But this is:
>
>> Now the bad news: I'm seeing something that's not very nice after a
>> period of intense writing to the drive. When I go back to the
>> ALI-specific patch, this problem doesn't seem to be there. Even more
>> worrying is that this is happening on the TI controller. (I have not
>> used the ALI controller as intensively yet.) Here is syslog:
>>
>> Jan 22 21:11:44 haydn kernel: ieee1394: sbp2: aborting sbp2 command
>> Jan 22 21:11:44 haydn kernel: sd 0:0:0:0:
>> Jan 22 21:11:44 haydn kernel:         command: Write (10): 2a 00 00 04
>> 00 ef 00 00 08 00
> [...]
>
> In theory, the status FIFO address patch should make such errors a
> little bit less likely. But the reality is obviously more complicated
> than that. What if you apply David's ALi-specific patch to ohci1394
> (the one which sets PhyUpperBound to 0x00010000) _and_ the status FIFO
> patch to sbp2, and replace 0xffff00000000ULL by 0x000100000000ULL in
> drivers/ieee1394/highlevel.c, hpsb_allocate_and_register_addrspace()?
>
> This should bring sbp2's status FIFO back into the same type of region
> where it was before on the TI controller, and make the ALi chip handle
> it the same way as the TI chip.
>
> But even if this helps on your setup, the real problem which causes
> command abortions must come from somewhere else. People have been
> reporting such problems for a long time now, mostly under Linux 2.6,
> but not so much under Linux 2.4.
I'll try this one of these days too.

Could these errors be related to one of the preempt options in the
kernel configuration? I seem to recall something about this somewhere. I
have CONFIG_PREEMPT_VOLUNTARY=y.

Just out of curiousity, what is the biggest obstacle to getting robust
ieee1394 device support?:
-unavailibility of specifications
-nonconformant devices
-something else?

Mark



