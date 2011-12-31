Date: Sat, 31 Dec 2011 13:16:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci: Register access failure
Message-ID: <20111231131624.43c4ddde@stein>
In-Reply-To: <0009bff2cf42c126b5895d351ffb5eb2.squirrel@krash.be>
References: <0009bff2cf42c126b5895d351ffb5eb2.squirrel@krash.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: nils@krash.be
Cc: linux1394-devel@lists.sf.net

On Dec 29 Nils Cant wrote:
> I was told to notify you of the following error message on my new computer:
> 
> Dec 27 23:31:27 fatty kernel: [    1.847407] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
> Dec 27 23:31:27 fatty kernel: [    1.847428] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
> 
> uname -a output: Linux fatty 3.1.0-1-amd64 #1 SMP Sun Dec 11 20:36:41 UTC
> 2011 x86_64 GNU/Linux
> (Debian wheezy)
> 
> lspci output and dmidecode in attachment
[...]
09:00.0 FireWire (IEEE 1394): O2 Micro, Inc. 1394 OHCI Compliant Host
Controller (rev 05) 09:00.1 SD Host controller: O2 Micro, Inc. Integrated
MMC/SD controller (rev 05) 09:00.2 Mass storage controller: O2 Micro, Inc.
O2 Flash Memory Card (rev 05)
[...]
> 
> It's a Dell Latitude E5520.

Thank you for informing us.  This "register access failure" interrupt is
something which the OHCI-1394 specification says can happen and may have
any kind of undesired result, but does not say how to recover from it.
Which is one of the reasons why we don't handle this condition yet apart
from emitting the log message.

By now we got reports that this condition happens on these controllers:

Texas Instruments PCIxx21 FireWire + CardBus + flash memory card
controller:
https://bugzilla.redhat.com/show_bug.cgi?id=608544

O2 Micro FireWire + flash memory card controller:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
http://marc.info/?l=linux1394-devel&m=132309283531423
http://marc.info/?l=linux1394-devel&m=132368567907469

Pinnacle Movieboard:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux.git;a=commit;h=7f7e37115a8b
http://marc.info/?l=linux1394-devel&m=130714243325962

In case of your O2 Micro controller, you might not notice any malfunction
after that "register access failure" at all, or you may be unable to use
any IEEE 1394 (FireWire) devices after it (if you had any of those), or
wakeup after system suspend or hibernation might not work.  The latter can
be worked around by configuring the firewire-ohci kernel module to be
unloaded before suspend or hibernation, or blacklisted as never to be
loaded at all.

If you want to do any of the latter, please look up Debian-specific
instructions on modprobe configuration.  Or can somebody here on the list
point to respective instructions?
-- 
Stefan Richter
-=====-==-== ==-- =====
http://arcgraph.de/sr/

