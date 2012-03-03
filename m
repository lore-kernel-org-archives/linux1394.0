Date: Sat, 3 Mar 2012 14:57:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Register access failure
Message-ID: <20120303145731.023dad65@stein>
In-Reply-To: <CAH=Psmqjxbej_bsVAAN30eQ80BqKhrhViRFTr5JgVk7vVhVQvA@mail.gmail.com>
References: <CAH=PsmrB1w3_t3zXdFwvEkbPS29wmvMgE__-Zq-JCdtEtp4WAQ@mail.gmail.com>
	<20120221164910.4ddc4b5b@stein>
	<CAH=Psmqjxbej_bsVAAN30eQ80BqKhrhViRFTr5JgVk7vVhVQvA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Steve Kroon <kroon@sun.ac.za>
Cc: linux1394-devel@lists.sf.net

On Feb 24 Steve Kroon wrote:
> It's a Dell Latitude E6520, output of the command requested:
> 
> user@host:~$ lspci -nn | grep 1394
> 0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] (rev
> 05)
> 
> It just appeared once, IIRC.  I can not remember if it was before or after,
> and since then I have been avoiding hibernating
> due to the error, using suspend instead.

Here is a list of similar reports:
http://marc.info/?l=linux1394-devel&m=132533395400436

> When I hibernated again this morning  to see if it would recur, I instead
> got some message about "firewire_ohci - please report to
> linux1394-devel@lists.sf.net" as it was going into hibernation.  When I
> tried to resume from hibernation, it gave me my grub prompt, I chose my
> linux install, the screen went blank for a while, and then the machine
> spontaneously rebooted again, and returned me to a clean Unity session (so
> all my open apps from before the hibernate were lost).

I am not sure whether the "register access failure" was the actual cause
of the crash and reboot during this restore attempt, but it could have
been.

Until we get around to implement sufficient handling of these failures in
the driver, and if you never actually attach any FireWire devices, you may
want to prevent firewire-ohci from being automatically loaded into the
kernel during boot.  How to configure this depends somewhat on the Linux
distribution.  It may be sufficient to add the line

blacklist firewire-ohci

to one of the files in /etc/modprobe.d/.  You can also add a new file with
this line there, with a filename of your choice.  But this step alone is
insufficient in distributions with older versions of modutils, or in
distributions which load firewire-ohci from an initrd (initial RAM disk)
instead of from the later root filesystem.  In the latter case, the
blacklisting needs to be taken over into the initrd image which needs to
be rebuilt for this purpose.  This again is a distribution-dependent step.
-- 
Stefan Richter
-=====-===-- --== ---==
http://arcgraph.de/sr/

