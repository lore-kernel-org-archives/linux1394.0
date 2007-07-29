Date: Sun, 29 Jul 2007 22:25:32 +0200
From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: linux1394-2.6.git maintenance note
Message-ID: <20070729202532.GA8001@EIS>
References: <46ACE527.1060408@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <46ACE527.1060408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 29, 2007 at 09:06:15PM +0200, Stefan Richter wrote:
> People who wish to receive updates for bases other than 2.6.23-rc* may
> have a look at http://me.in-berlin.de/~s5r6/linux1394/updates/.

Assuming that the v542 patch already contains your multi lu changes 
you wanted to see some test results for, I applied it to 2.6.22 and 
got horrible results with my dual bay enclosure (OXFW911, 80GB HDD, 
DVD burner) in combination with my ALi Corporation M5253 P1394 OHCI 
1.1 Controller card.

When turning the device on, the system becomes completely unresponsive 
for about 30 seconds, with these messages in dmesg:

[  135.700688] firewire_core: created new fw device fw2 (4 config rom retries, S400)
[  137.697504] firewire_sbp2: orb reply timed out, rcode=0x11
[  139.694813] firewire_sbp2: orb reply timed out, rcode=0x11
[  139.694820] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  139.697838] firewire_sbp2: management write failed, rcode 0x13
[  141.891853] firewire_sbp2: orb reply timed out, rcode=0x11
[  143.889162] firewire_sbp2: orb reply timed out, rcode=0x11
[  145.886473] firewire_sbp2: orb reply timed out, rcode=0x11
[  147.883781] firewire_sbp2: orb reply timed out, rcode=0x11
[  149.881089] firewire_sbp2: orb reply timed out, rcode=0x11
[  151.878398] firewire_sbp2: orb reply timed out, rcode=0x11
[  153.875706] firewire_sbp2: orb reply timed out, rcode=0x11
[  155.873016] firewire_sbp2: orb reply timed out, rcode=0x11
[  157.870325] firewire_sbp2: orb reply timed out, rcode=0x11
[  159.867634] firewire_sbp2: orb reply timed out, rcode=0x11
[  161.864942] firewire_sbp2: orb reply timed out, rcode=0x11
[  161.864947] firewire_sbp2: failed to login to fw2.1 LUN 0001
[  163.862252] firewire_sbp2: orb reply timed out, rcode=0x11
[  163.862257] firewire_sbp2: failed to login to fw2.0 LUN 0000

I turned the device off:

[  203.988484] firewire_sbp2: management write failed, rcode 0x13
[  203.988489] firewire_sbp2: removed sbp2 unit fw2.0
[  203.988526] firewire_sbp2: management write failed, rcode 0x13
[  203.988528] firewire_sbp2: removed sbp2 unit fw2.1

Plugging / unplugging the powered device gives the same result.

I also still haven't kicked out my Creative Audigy sound card because 
I'm lazy... with the SB Audigy Firewire port the results are entirely 
different, it detects the devices without a hitch:

[ 1374.771699] firewire_core: created new fw device fw2 (0 config rom retries, S400)
[ 1374.775893] firewire_sbp2: logged in to sbp2 unit fw2.0 LUN 0000 (0 retries)
[ 1374.778501] scsi 2:0:4:0: Direct-Access-RBC ST380021 A                3.75 PQ: 0 ANSI: 4
[ 1374.788117] sd 2:0:4:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[ 1374.788566] sd 2:0:4:0: [sde] Write Protect is off
[ 1374.788570] sd 2:0:4:0: [sde] Mode Sense: 11 00 00 00
[ 1374.789435] sd 2:0:4:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[ 1374.790796] sd 2:0:4:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[ 1374.791247] sd 2:0:4:0: [sde] Write Protect is off
[ 1374.791251] sd 2:0:4:0: [sde] Mode Sense: 11 00 00 00
[ 1374.792112] sd 2:0:4:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[ 1374.792119]  sde: sde1
[ 1374.799982] sd 2:0:4:0: [sde] Attached SCSI disk
[ 1374.800023] sd 2:0:4:0: Attached scsi generic sg4 type 14
[ 1374.804323] firewire_sbp2: logged in to sbp2 unit fw2.1 LUN 0001 (0 retries)
[ 1374.808702] scsi 2:0:5:1: CD-ROM            _NEC     DVD_RW ND-1300A  1.0C PQ: 0 ANSI: 0
[ 1374.815981] sr0: scsi3-mmc drive: 40x/40x writer cd/rw xa/form2 cdda tray
[ 1374.816037] sr 2:0:5:1: Attached scsi CD-ROM sr0
[ 1374.816073] sr 2:0:5:1: Attached scsi generic sg5 type 5
[ 1374.816091] firewire_core: phy config: card 1, new root=ffc0, gap_count=5
[ 1374.818685] firewire_sbp2: management write failed, rcode 0x12
[ 1374.818719] firewire_sbp2: management write failed, rcode 0x12
[ 1375.022036] firewire_sbp2: reconnected to unit fw2.0 LUN 0000 (1 retries)
[ 1375.026236] firewire_sbp2: reconnected to unit fw2.1 LUN 0001 (1 retries)

I unplugged the device:

[ 1556.861328] sd 2:0:4:0: [sde] Synchronizing SCSI cache
[ 1556.863728] sd 2:0:4:0: [sde] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
[ 1556.863802] firewire_sbp2: management write failed, rcode 0x13
[ 1556.863805] firewire_sbp2: removed sbp2 unit fw2.0
[ 1556.865022] firewire_sbp2: management write failed, rcode 0x13
[ 1556.865025] firewire_sbp2: removed sbp2 unit fw2.1

After this test, I plugged the device back into the ALi controller 
again to see if it's just coincidence - but I got no reaction from 
the kernel at all, no messages, nothing. It does not detect even 
multiple (un)plugs of the running device, as if something got stuck. 
Turning the device off, and on again, I get again the 30 second hang 
with exactly the same messages as above.

Back into the SB Audigy controller, it detects both devices again 
without a hitch, same messages as above. So the multi lun seems 
to work fine, but the drivers don't seem to like my ALi controller 
at all. With the old drivers, the enclosure works fine on both of 
the controllers.

Except for a simple hdparm -Tt and an eject for the DVD burner, 
I did not actually do any I/O tests with the devices themselves; 
so this is about detection only.

I'm not 100% sure, but I was under the impression that I tried 
the new stack earlier and it did work with both controllers at 
the time (although it detected only one device). But since I 
switched controllers a couple of times (the VIA one I had before 
gave me some trouble, if you can remember) so I might be mistaken 
about that.

Regards
Andreas Klauer



