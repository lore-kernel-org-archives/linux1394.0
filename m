Message-ID: <4C655702.1090005@s5r6.in-berlin.de>
Date: Fri, 13 Aug 2010 16:30:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Split_Timeout, "unsolicited response", and RAID enclosures
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

as has been discussed in the past, some IIDC cameras and some audio
devices are not entirely IEEE 1212/ IEEE 1394 compliant in the regard
that they do not honour Split_Timeout and send a response after
transaction time-out at certain occasions.

For a while, I also observed rare occurrences of such "unsolicited
response"s also with an Onnto dataTale RSM4QO, which is a four disk RAID
enclosure based on OXUF936QSE.  I am using it with four Seagate disks in
RAID 5 mode.

Recently I also got an inXtron (ex MacPower) Hydra Super-S LCM which is
also based on OXUF936QSE and which I am using with four Western Digital
disks in RAID 5 mode.  I use one RAID to back up the other, and thus I
gained a rather straight-forward test case to reproduce the "unsolicited
response"s --- simply diff --recursive between the two disks.  But
another simple but annoying test case that reproduces this is simply
playing back a video that is stored on either one of these disks.  In
that case, much less traffic is going on becuase the I/O bandwidth is
much higher than the video bandwidth, but it still hits the issue
reliably and is then noticed not only in the system log but also by the
video hanging during SCSI transaction time-out.

Here is a portion of the system log during the heavy-I/O "diff
--recursive" test case.  The dataTale is fw8.0 and connected to a FW643e
controller, the Hydra is fw1.0 and connected to a XIO2213B controller
(listed by lspci as XIO2213A).

> Aug  8 18:14:27 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:14:27 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 21)
> Aug  8 18:14:27 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 22)
> Aug  8 18:14:27 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 23)
> Aug  8 18:14:27 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 24)
> Aug  8 18:14:27 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:14:57 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

> Aug  8 18:29:17 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:29:17 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 23)
> Aug  8 18:29:17 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 24)
> Aug  8 18:29:17 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 25)
> Aug  8 18:29:17 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 26)
> Aug  8 18:29:17 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:29:48 stein kernel: firewire_sbp2: fw8.0: sbp2_scsi_abort

> Aug  8 18:34:21 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 25)
> Aug  8 18:34:21 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 26)
> Aug  8 18:34:21 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 27)
> Aug  8 18:34:21 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 28)
> Aug  8 18:34:21 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:34:21 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:34:43 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 13)
> Aug  8 18:34:43 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:34:51 stein kernel: firewire_sbp2: fw8.0: sbp2_scsi_abort
> Aug  8 18:35:14 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

> Aug  8 18:44:30 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 22)
> Aug  8 18:44:30 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 23)
> Aug  8 18:44:30 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 24)
> Aug  8 18:44:30 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:44:30 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:45:00 stein kernel: firewire_sbp2: fw8.0: sbp2_scsi_abort

> Aug  8 18:54:40 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel c)
> Aug  8 18:54:40 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel d)
> Aug  8 18:54:40 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel e)
> Aug  8 18:54:40 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel f)
> Aug  8 18:54:40 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:54:40 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 18:55:10 stein kernel: firewire_sbp2: fw8.0: sbp2_scsi_abort

> Aug  8 19:15:19 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 27)
> Aug  8 19:15:19 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 28)
> Aug  8 19:15:19 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 29)
> Aug  8 19:15:19 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 2a)
> Aug  8 19:15:19 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:15:19 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:15:49 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

> Aug  8 19:35:13 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 15)
> Aug  8 19:35:13 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 16)
> Aug  8 19:35:13 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 17)
> Aug  8 19:35:13 stein kernel: firewire_core: Unsolicited response (source ffc1, tlabel 18)
> Aug  8 19:35:13 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:35:13 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:35:43 stein kernel: firewire_sbp2: fw8.0: sbp2_scsi_abort

> Aug  8 19:50:48 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel c)
> Aug  8 19:50:48 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel d)
> Aug  8 19:50:48 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel e)
> Aug  8 19:50:48 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel f)
> Aug  8 19:50:48 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:50:48 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:50:48 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 19:51:19 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

> Aug  8 20:06:01 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 4)
> Aug  8 20:06:01 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 5)
> Aug  8 20:06:01 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 6)
> Aug  8 20:06:01 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 7)
> Aug  8 20:06:01 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 20:06:01 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 20:06:32 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

> Aug  8 20:11:07 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 17)
> Aug  8 20:11:07 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 18)
> Aug  8 20:11:07 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 19)
> Aug  8 20:11:07 stein kernel: firewire_core: Unsolicited response (source ffc0, tlabel 1a)
> Aug  8 20:11:07 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 20:11:07 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 20:11:07 stein kernel: firewire_sbp2: status write for unknown orb
> Aug  8 20:11:38 stein kernel: firewire_sbp2: fw1.0: sbp2_scsi_abort

As you can see, there is a very suspicions period of circa 5, 10, 15, 20
or more minutes between occurrences of "unsolicited responses" (always a
multiple of circa 5 minutes).

So I grabbed the latest firmwares for either device from the vendors'
support sites.  (The firmwares of the two RAID enclosures differ because
the Hydra has a few more features than the dataTale.)  After the update,
the dataTale seems to be cured of that problem but the Hydra still
behaves the same.

Hence I increased Split_Timeout on the XIO2213B local node first from
the default 0.1ms to 0.2ms which did not make a difference, then to 2s.
With this setting, no "unsolicited response", no "status write for
unknown orb", and no "sbp2_scsi_abort" happened anymore.

So, this is very much a firmware bug here.  It is non-fatal since the
SCSI stack recovers from it just fine (at least as far as I tested the
Hydra for now; there were also rare occurrences where the dataTale's
SBP-2 unit went away and came back and the dataTale resetting the bus,
resulting in firewire-core destroying the device and creating a new one
shortly thereafter --- but this is obviously a rather different failure
mode).

However, these failures make the device less useful for anything else
than a backup medium, since applications hang in I/O wait if they read
or write while the disk bridge's transaction layer is unresponsive.

While it can be fixed by firmware update in case of the dataTale, that
update requires a Windows PC, and no such firmware fix exists yet for
the Hydra...  Hence, we (or I :-) need a workaround in firewire-sbp2.
Obviously the workaround is to count a write transaction to ORB_Pointer
which ends with RCODE_CANCELLED as a success.

(Another possible workaround is to increase Split_Timeout, as mentioned.)

Currently, an ORB_Pointer write with RCODE_CANCELLED will let
firewire-sbp2 tell SCSI core that the entire SCSI transaction failed;
SCSI core's error handler thread will then call firewire-sbp2's
sbp2_scsi_abort which issues a write transaction to Agent_Reset that
also triggers an unsolicited response.  BTW; I wonder why there aren't
exactly two "unsolicited response" in these cases.  I guess the SCSI
stack retried the request immediately, which would also explain why
there are more than one "status write for unknown orb" at a time.

Anyway.  I suspect it cannot hurt to treat RCODE_CANCELLED just like
RCODE_COMPLETE in case of ORB_Pointer writes for command ORBs --- maybe
not in case of management ORBs.  The worst that happens in case of
either command ORBs or management ORBs for which the agent register
write failed is that the possibly rather long SCSI/ SBP-2 transaction
timeout has to be endured.  I'm going to have to find out whether this
can lead to real regressions.
-- 
Stefan Richter
-=====-==-=- =--- -==-=
http://arcgraph.de/sr/



