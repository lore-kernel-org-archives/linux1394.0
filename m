Date: Sat, 3 Dec 2011 13:44:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [BUG] Firewire nonfunctional after suspend on dell Latitude XT3
Message-ID: <20111203134457.7fe86921@stein>
In-Reply-To: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
References: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ming Lei <tom.leiming@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 02 Ming Lei wrote:
> On 3.2 -rc2,  firewire HDD. can't be recognized on our test machine after
> system sleep,
[...]
> [1], https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688/comments/4

(By the way, thank you for forwarding reports to the upstream list.)

Better to read the whole bug,
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
Comment 0 says:
Package: linux-image-3.0.0-12-generic-pae 3.0.0-12.20

Part of comment 1, attachment CurrentDmesg.txt:

First, boot and proper login to a FireWire disk:

[    2.438774] firewire_ohci 0000:09:00.0: PCI INT A -> GSI 17 (level, low) -> IRQ 17
[    2.438783] firewire_ohci 0000:09:00.0: setting latency timer to 64
[    2.492490] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
[    2.991751] firewire_core: created device fw0: GUID 0326ee81314fc000, S400
[  113.805854] firewire_core: created device fw1: GUID 00402603e0d00409, S400
[  113.805867] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  113.836320] scsi6 : SBP-2 IEEE-1394
[  114.499306] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
[  114.505159] scsi 6:0:0:0: Direct-Access     WDC WD50 00AAKS-00V1A0         PQ: 0 ANSI: 4
[  114.505548] sd 6:0:0:0: Attached scsi generic sg1 type 0
[  114.509222] sd 6:0:0:0: [sdb] 976773168 512-byte logical blocks: (500 GB/465 GiB)
[  114.511793] sd 6:0:0:0: [sdb] Write Protect is off
[  114.511804] sd 6:0:0:0: [sdb] Mode Sense: 10 00 00 00
[  114.513896] sd 6:0:0:0: [sdb] Cache data unavailable
[  114.513905] sd 6:0:0:0: [sdb] Assuming drive cache: write through
[  114.522632] sd 6:0:0:0: [sdb] Cache data unavailable
[  114.522641] sd 6:0:0:0: [sdb] Assuming drive cache: write through
[  118.905819]  sdb: sdb1
[  118.937197] sd 6:0:0:0: [sdb] Cache data unavailable
[  118.937207] sd 6:0:0:0: [sdb] Assuming drive cache: write through
[  118.937216] sd 6:0:0:0: [sdb] Attached SCSI disk

004026 is the OUI of Buffalo, Inc..  Besides this, the report does not yet
tell us about the external FireWire device(s) that the reporter is having
trouble with.

Then the suspend/ resume cycle:

[  136.435078] firewire_ohci 0000:09:00.0: restoring config space at offset 0xf (was 0x100, writing 0x10a)
[  136.435104] firewire_ohci 0000:09:00.0: restoring config space at offset 0x3 (was 0x800000, writing 0x800010)
[  136.435111] firewire_ohci 0000:09:00.0: restoring config space at offset 0x1 (was 0x100000, writing 0x100006)
[  136.435298] PM: early resume of devices complete after 4.759 msecs
[  136.490371] firewire_core: skipped bus generations, destroying all nodes
[  136.989955] firewire_core: rediscovered device fw0
[  137.008414] firewire_core: rediscovered device fw1
[  137.008428] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  138.770332] firewire_sbp2: fw1.0: error status: 0:9
[  138.770334] firewire_sbp2: fw1.0: failed to reconnect
[  138.886942] PM: resume of drv:scsi dev:host6 complete after 2444.793 msecs
[  138.886949] PM: resume of drv:scsi_host dev:host6 complete after 2444.788 msecs
[  138.886954] PM: resume of drv:scsi dev:target6:0:0 complete after 2444.780 msecs
[  138.886961] sd 6:0:0:0: [sdb] Starting disk
[  138.998846] firewire_sbp2: fw1.0: error status: 0:4
[  139.441890] firewire_sbp2: fw1.0: error status: 0:4
[  139.670145] firewire_sbp2: fw1.0: error status: 0:4
[  140.124559] firewire_sbp2: fw1.0: error status: 0:4
[  140.353026] firewire_sbp2: fw1.0: error status: 0:4
[  140.796050] firewire_sbp2: fw1.0: error status: 0:4
[  141.024334] firewire_sbp2: fw1.0: error status: 0:4
[  141.478360] firewire_sbp2: fw1.0: error status: 0:4
[  141.706834] firewire_sbp2: fw1.0: error status: 0:4
[  142.149485] firewire_sbp2: fw1.0: error status: 0:4
[  142.378207] firewire_sbp2: fw1.0: error status: 0:4
[  142.832307] firewire_sbp2: fw1.0: error status: 0:4
[  142.832309] firewire_sbp2: fw1.0: failed to login to LUN 0000
[  142.834792] sd 6:0:0:0: [sdb] START_STOP FAILED
[  142.834799] sd 6:0:0:0: [sdb]  Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
[  142.834820] pm_op(): scsi_bus_resume_common+0x0/0x50 returns 131072
[  142.834839] PM: resume of drv:sd dev:6:0:0:0 complete after 6395.770 msecs
[  142.834843] PM: Device 6:0:0:0 failed to resume async: error 131072
[  142.834849] PM: resume of drv:scsi_disk dev:6:0:0:0 complete after 3951.045 msecs
[  142.834854] PM: resume of drv:scsi_device dev:6:0:0:0 complete after 6395.786 msecs
[  142.834862] PM: resume of devices complete after 6404.619 msecs
[  142.835090] PM: resume devices took 6.404 seconds
[  142.835143] PM: Finishing wakeup.
[  142.835144] Restarting tasks ... done.
[  152.465992] sd 6:0:0:0: [sdb] Stopping disk
[  152.466173] sd 6:0:0:0: [sdb] START_STOP FAILED
[  152.466182] sd 6:0:0:0: [sdb]  Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
[  152.485830] firewire_sbp2: released fw1.0, target 6:0:0
[  158.215586] scsi7 : SBP-2 IEEE-1394
[  158.215759] firewire_core: created device fw1: GUID 00402603e0d00409, S400
[  158.215773] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  158.857697] firewire_sbp2: fw1.0: error status: 0:4
[  159.504987] firewire_sbp2: fw1.0: error status: 0:4
[  160.141393] firewire_sbp2: fw1.0: error status: 0:4
[  160.777810] firewire_sbp2: fw1.0: error status: 0:4
[  161.413365] firewire_sbp2: fw1.0: error status: 0:4
[  162.048833] firewire_sbp2: fw1.0: error status: 0:4
[  162.048843] firewire_sbp2: fw1.0: failed to login to LUN 0000

Some observations:

  - There is no message along the lines of "PM: resume of
    drv:firewire_ohci dev:0000:09:00.0 complete after ...msecs".
    Should there be such a message?

  - There is no "Register access failure".

  - After PM resume, self ID receive DMA, AT-req DMA, and AR-resp DMA
    work fine, which is evident by "rediscovered device fw1" from
    firewire-core.

  - Ditto, physical DMA and AR-req DMA work, since firewire-sbp2
    receives an SBP-2 reconnect status block and six pairs of SBP-2
    login and logout status blocks from the target.

So, to me it looks unlikely that there is a controller problem.

More likely to me is that the target firmware is crap since it
refuses re-login.  The status codes mean:

  - Received for the reconnect request ORB:
    0:9 = Request complete.  Function rejected.

  - Received for each logout and login request ORB:
    0:4 = Request complete.  Access denied.

Of course, there /still/ could be a controller problem because
perhaps the physical DMA delivered malformed reconnect or logout
or login ORBs to the target.  But I think this is highly unlikely.

So far, I don't know what to make of this information.

Comment 6 of the bug:
"I believe the way you put the system to sleep is causing the issue. If I
put the system to sleep through the applet, it will be able to automount
the firewire hdd after resuming."

Comment 7:
"In fact, the way of pm_test on devices only puts all devices into sleep
and keeps them in sleep state for 5 secs, then resumes all devices."

So, the disk is fine after resume if the PC was suspended only for a few
seconds, but becomes inaccessible if the PC was suspended for longer?

Or does the HDD keep spinning in one case and spins down in the other?
Of course, either way /should/ work.  But if it makes a difference, it
would mean that the target itself enters a low power state from which it
is unable to resume due to a firmware bug.

Would
# echo 0 > /sys/class/scsi_disk/6:0:0:0/manage_start_stop
before suspend make a difference?
-- 
Stefan Richter
-=====-==-== ==-- ---==
http://arcgraph.de/sr/



