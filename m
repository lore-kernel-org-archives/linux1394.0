Message-ID: <4A3FAFE7.9010300@s5r6.in-berlin.de>
Date: Mon, 22 Jun 2009 18:23:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 13501] Resuming from Suspend To Ram (S3) Causes firewire
	disk to be redected.
References: <bug-13501-4803@http.bugzilla.kernel.org/>
	<200906211959.n5LJxrDV018962@demeter.kernel.org>
In-Reply-To: <200906211959.n5LJxrDV018962@demeter.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

(Did I forgot to forward the initial report?...  Maxtor One Touch 4 Plus 
1TB comes back after resume but immediately goes away again, so the 
drivers detach from it.  The effect is the same as if the drivers 
weren't able to re-attach the Maxtor after resume.  Mounted filesystem 
is lost.  The Maxtor is re-created as a new different /dev/sd*.)

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=13501
[...]
> I've ran the tests and found that the workaround
> didn't work either. I've executed following scenarios:
> - Disk unmounted, no workarounds enabled.
> - Disk unmounted, workaround 0x20 enabled.
> - Disk mounted, workaround 0x20 enabled.
> - Disk mounted, workaround 0x20 enabled with debug level 7.
> 
> I also noted some strange behaviour of the disk which is not software related
> but related to design of the disk. When disk is plugged in it spins up briefly
> and then stops (self test and boot?), then spins up again. This is its
> behaviour since day one. It suggests me that disk waits a bit to become ready
> and kernel is too impatient about its command replies.
> 
> I also tend to think that this was not happening before because firewire drives
> are scanned last and this behaviour was deterministic. Now firewire devices are
> probed first on boot and resume so on resume probing occurs before disk is
> ready (this brings another problem of changing resume device if the disk is not
> present but this is another matter).
> 

Subsequent tracker entries from the reporter contain logs.
-- 
Stefan Richter
-=====-==--= -==- =-==-
http://arcgraph.de/sr/



