Message-ID: <41AF7A26.9060407@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Fw: FireWire DVD-R ... a never ending story
References: <20041127012539.5fe2b819.akpm@osdl.org>
In-Reply-To: <20041127012539.5fe2b819.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  2 12:25:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, Clemens Schwaighofer <cs@tequila.co.jp>

> Begin forwarded message:
> Date: Sat, 27 Nov 2004 15:28:18 +0900
> From: Clemens Schwaighofer <cs@tequila.co.jp>
> To: Linux kernel <linux-kernel@vger.kernel.org>
...
> Right now I am running 2.6.10-rc1-mm5 on a debian/unstable.
...
> Something happnes (perhaps my dvd-r is broken), but I turned it off, and
> on again and it doesn't get recognized again, more, all Firewire traffic
> is blocked.

At which level? 1394 or scsi?

> I reboot this time the dvd-r is on, but after the reboot the dvd-r
> doesn't get recognized. So I turn it off. Reboot and afterwards turn it
> on. It gets recognized.

"Recognition" may fail at different levels --- recognition by the 
nodemgr in ieee1394, login routine in sbp2, scanning by the scsi driver, 
other handling by userspace.

If SBP-2 devices need a power cycle in order to become "recognized" 
again, a non-conformant or not robust enough firmware may be the culprit.

> Now I play around and turn it on and off a view times until this happend
> [dmesg see below]. After this oops, no more access to the two other hard
> disks.

Because the scsi driver went down, which is another matter.

> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Error parsing configrom for node 0-01:1023
> ieee1394: Error parsing configrom for node 0-02:1023
> ieee1394: Error parsing configrom for node 0-03:1023

Either the nodemgr of ieee1394 either does not comes through to the 
nodes e.g. because a bus reset just went off --- or it did get through 
but did not catch the responses because the ieee1394 transaction layer 
is buggy (There are continuously reports of interrupted data transfers 
or failures of early device probing under kernel 2.6 which make me 
suspect that the ieee1394 transaction layer or underlying code is 
defective --- in kernel 2.6, in contrast to kernel 2.4.) --- or there is 
something wrong in the config ROM parsing code of the 1394 driver suite.

> ieee1394: The root node is not cycle master capable; selecting a new
> root node and resetting...

This is a normal function of bus management which is required for 
streaming applications like audio/video but not for SBP-2. There was a 
case discussed on linux1394-user where this reset function made an SBP-2 
device unresponsive to subsequent nodemgr scans, but with different 
symptoms than here.

> ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[00e03600500008f2]
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node changed: 0-01:1023 -> 0-02:1023
> ieee1394: Node changed: 0-02:1023 -> 0-03:1023
> ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
> ieee1394: sbp2: Logged out of SBP-2 device
> ieee1394: sbp2: Logged into SBP-2 device
 > ieee1394: Node 0-02:1023: Max speed [S400] - Max payload [2048]

After each bus reset sbp2 has to reconnect to units which it had been 
logged in. Sometimes the reconnect is not granted, so a regular login is 
attempted by sbp2 which obviously succeeded for one of the units here.

> ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
> ieee1394: sbp2: Logged out of SBP-2 device
> ieee1394: sbp2: Logged into SBP-2 device
> ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]

Another success.

> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node changed: 0-02:1023 -> 0-01:1023
> ieee1394: Node changed: 0-03:1023 -> 0-02:1023

Another bus reset. Perhaps the user plugged the 3rd device out which 
caused this reset. --- People should always post time stamps with the 
log lines, else it is impossible to figure out what is going on. Some 
inserted comments on the actions of the user in between the log lines 
would also not hurt. Please do not post dmesg output. Look into 
/var/log/messages.

> ieee1394: Reconnected to SBP-2 device
> ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00e03600500008f2]

"Suspended" means "removed" in most cases.

> ieee1394: Reconnected to SBP-2 device
> ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Error parsing configrom for node 0-01:1023
> ieee1394: Error parsing configrom for node 0-02:1023
> ieee1394: Error parsing configrom for node 0-03:1023

Another reset has happened and caused nodemgr to fetch the config ROMs 
again. Looks like the DVD-R was plugged back in. Again, the ROM scanning 
fails for an unknown reason.

> ieee1394: Node suspended: ID:BUS[0-02:1023]  GUID[08004603011109a9]
> ieee1394: Node suspended: ID:BUS[0-01:1023]  GUID[0010b920003d932d]

Two nodes were removed now. Why?

>  target1:0:1: Illegal state transition <NULL>->cancel
> Badness in scsi_device_set_state at drivers/scsi/scsi_lib.c:1713
>  [<c02f28a3>] scsi_device_set_state+0xc4/0x122
...

This looks familiar.

Either the scsi driver or one of its protocol drivers (namely sr_mod) 
got a problem with the removal of a device. It has been always been hard 
for sbp2 with its hotplugged devices to work with scsi. I am not 
informed whether the scsi people finally have designed and implemented a 
programming interface for removable devices now. Anyway, judging from 
the traffic at linux1394-devel/-user, right now there is simply no 
person with in-depth knowledge of linux-scsi (and basic knowledge of the 
ieee1394/sbp2 combo) who is actively looking into sbp2 + scsi + scsi's 
high level. But a thorough review is badly needed now.

At least in case of Linux 2.6.8.1 (I did not try a newer one yet) I am 
quite sure that there are bugs in sr_mod related to device removal.

Finally a suggestion to the original poster: If SBP-2 is important to 
you, consider installing the stable kernel, 2.4.
-- 
Stefan Richter
-=====-=-=-- ==-- ---=-
http://arcgraph.de/sr/



