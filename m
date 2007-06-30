Message-ID: <4686DF54.8060705@s5r6.in-berlin.de>
Date: Sun, 01 Jul 2007 00:55:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 can not login to momobay
References: <20070630193711.GA10325@suse.de>
In-Reply-To: <20070630193711.GA10325@suse.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
> I installed openSuSE 10.2 onto a momobay CX-1 on my iBook2.
> Booting works ok with 2.6.18.8. Sometimes sbp2 can not login to the device,
> it needs a few retries.

How do these retries happen?

> If I use the firmware bootselector, then the drive or the controller is
> left in an odd state and sbp2 can not login. If I unplug the device, it
> will eventually work.
> 
> Today I tried  the new firewire driver. It could not login unless I
> unplug the device while the initrd waits for the root devicenode to
> appear.
> Any ideas how to fix it?

A hypothesis:  The host is already registered as logged in, hence the
target firmware rejects the new login attempt.  Of course there was at
least one bus reset before this login attempt, but the old login is kept
valid for up to "reconnect_hold + 2" seconds, and a reconnect rather
than login is expected during this period.  (SBP-2 clauses 8.2 and 8.3)

A note on the drivers' login strategies:

  - The old drivers wait 0.25 seconds after bus reset, then reads ROMs,
    then waits 1 second, then attempts login once.

  - The new drivers wait 0.5 seconds after bus reset, then read ROMs,
    then immediately attempt login.  If login fails, it is retried again
    after 0.2 more seconds.  Up to 5 attempts are launched.  (Or even
    more in special cases.)

> scsi0 : SBP-2 IEEE-1394
> firewire_sbp2: Workarounds for node fw1.0: 0x6 (firmware_revision 0x002800, model_id 0x001010)
> firewire_core: created new fw device fw1 (0 config rom retries)
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> firewire_sbp2: management write failed, rcode 0x13
> firewire_sbp2: error status: 0:4
[...output from other drivers...]
> firewire_sbp2: error status: 0:4
> firewire_sbp2: error status: 0:4
> firewire_sbp2: error status: 0:4
> firewire_sbp2: error status: 0:4
> firewire_sbp2: error status: 0:4
> firewire_sbp2: failed to login to fw1.0
> firewire_sbp2: management write failed, rcode 0x13
> firewire_sbp2: removed sbp2 unit fw1.0

"rcode 0x13" means that there was a bus reset; particularly that the bus
generation for which the request was sent from fw-sbp2 to mid/low-level
didn't match the bus generation in the low level.  But fw-sbp2 recovers
from that.  The bus reset causes fw-sbp2 to reset its retry counter,
which seems to be the reason that you got more than 5 login retries.

"error status: 0:4" comes from the target and means "Access denied".
That's in agreement with my hypothesis, but not 100% proof.

Possible fixes:

  - If a login attempt is answered with "Access denied", send a logout.
    (We can't try a reconnect because we can't take over OpenFirmware's
    login ID and status FIFO.)

  - Use longer delays between login retries, in hope that the old login
    is eventually invalidated.  Alas we don't know which reconnect_hold
    period was negotiated by the OpenFirmware.

The second one is easy for you to test:  In fw-sbp2.c::sbp2_login(),
replace "DIV_ROUND_UP(HZ, 5)" by for example HZ.  You can in addition
raise the limit of sd->retries there.
-- 
Stefan Richter
-=====-=-=== -=== ----=
http://arcgraph.de/sr/



