From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 90631] New: 3.18.1-2.fc22.x86_64
Date: Fri, 02 Jan 2015 18:37:18 +0000
Message-ID: <bug-90631-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=90631

            Bug ID: 90631
           Summary: 3.18.1-2.fc22.x86_64
           Product: Drivers
           Version: 2.5
    Kernel Version: error status: 0:9 failed to reconnect
          Hardware: All
                OS: Linux
              Tree: Fedora
            Status: NEW
          Severity: normal
          Priority: P1
         Component: IEEE1394
          Assignee: drivers_ieee1394@kernel-bugs.osdl.org
          Reporter: bugzilla@colorremedies.com
        Regression: No

1. Firewire Compact Flash (CF) card reader is connected.
2. CF card is inserted into the card reader.
operates normally
3. remove CF card
4. reinsert the same or a new CF card
Errors

Work around, unplug FW card reader, plug-in FW card reader. Now it works again.
Thus no ability to use the card reader while it's persistently plugged in.

[   32.971078] firewire_core 0000:04:00.0: phy config: new root=ffc1,
gap_count=5
[   33.475998] firewire_core 0000:04:00.0: created device fw1: GUID
0030ffb40001656d, S400
[   33.484183] scsi host6: SBP-2 IEEE-1394
[   33.684705] firewire_sbp2 fw1.0: logged in to LUN 0000 (0 retries)
[   33.685810] scsi 6:0:0:0: Direct-Access     OXSEMI   FWIRE CF READER  1.0 
PQ: 0 ANSI: 4
[   33.688709] sd 6:0:0:0: Attached scsi generic sg2 type 0
[   33.690726] sd 6:0:0:0: [sdb] Attached SCSI removable disk
[   54.295154] firewire_core 0000:04:00.0: phy config: new root=ffc1,
gap_count=5
[   54.797653] sd 6:0:0:0: [sdb] Stopping disk
[   54.827664] sd 6:0:0:0: [sdb] START_STOP FAILED
[   54.827674] sd 6:0:0:0: [sdb]  
[   54.827679] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
[   56.835563] firewire_sbp2 fw1.0: ORB reply timed out, rcode 0x11
[   56.838909] firewire_sbp2 fw1.0: released target 6:0:0
[   56.846910] scsi host7: SBP-2 IEEE-1394
[   56.847170] firewire_core 0000:04:00.0: refreshed device fw1
[   57.047114] firewire_sbp2 fw1.0: logged in to LUN 0000 (0 retries)
[   57.048835] scsi 7:0:0:0: Direct-Access     OXSEMI   FWIRE CF READER  1.0 
PQ: 0 ANSI: 4
[   57.053761] sd 7:0:0:0: Attached scsi generic sg2 type 0
[   57.055007] sd 7:0:0:0: [sdb] 7831152 512-byte logical blocks: (4.00 GB/3.73
GiB)
[   57.056808] sd 7:0:0:0: [sdb] Write Protect is off
[   57.056817] sd 7:0:0:0: [sdb] Mode Sense: 11 00 00 00
[   57.057346] sd 7:0:0:0: [sdb] Cache data unavailable
[   57.057351] sd 7:0:0:0: [sdb] Assuming drive cache: write through
[   57.065666]  sdb: unknown partition table
[   57.072448] sd 7:0:0:0: [sdb] Attached SCSI removable disk
[  147.790934]  sdb: unknown partition table
[  152.361735]  sdb: unknown partition table
[  171.106625]  sdb: unknown partition table
[  173.569275] firewire_core 0000:04:00.0: phy config: new root=ffc1,
gap_count=5
[  174.070890] firewire_sbp2 fw1.0: error status: 0:9
[  174.070905] firewire_sbp2 fw1.0: failed to reconnect
[  174.270880] firewire_sbp2 fw1.0: error status: 0:9
[  174.272098] firewire_sbp2 fw1.0: logged in to LUN 0000 (0 retries)
[  242.872897] firewire_sbp2 fw1.0: error status: 0:9
[  242.872912] firewire_sbp2 fw1.0: failed to reconnect
[  243.073049] firewire_sbp2 fw1.0: error status: 0:9
[  244.512902] firewire_sbp2 fw1.0: error status: 1:0
[  244.713162] firewire_sbp2 fw1.0: error status: 0:9
[  266.483734] firewire_core 0000:04:00.0: phy config: new root=ffc1,
gap_count=5
[  266.994460] scsi host8: SBP-2 IEEE-1394
[  266.994748] firewire_core 0000:04:00.0: created device fw2: GUID
0030ffb40001656d, S400
[  268.625863] firewire_sbp2 fw2.0: logged in to LUN 0000 (0 retries)
[  268.627625] scsi 8:0:0:0: Direct-Access     OXSEMI   FWIRE CF READER  1.0 
PQ: 0 ANSI: 4
[  268.632093] sd 8:0:0:0: Attached scsi generic sg3 type 0
[  268.633492] sd 8:0:0:0: [sdc] 7831152 512-byte logical blocks: (4.00 GB/3.73
GiB)
[  268.634588] sd 8:0:0:0: [sdc] Write Protect is off
[  268.634599] sd 8:0:0:0: [sdc] Mode Sense: 11 00 00 00
[  268.635224] sd 8:0:0:0: [sdc] Cache data unavailable
[  268.635235] sd 8:0:0:0: [sdc] Assuming drive cache: write through
[  268.643356]  sdc: sdc1
[  268.650435] sd 8:0:0:0: [sdc] Attached SCSI removable disk
[  274.699786] firewire_sbp2 fw1.0: ORB reply timed out, rcode 0x11
[  274.701672] sd 7:0:0:0: [sdb] Stopping disk
[  274.731839] sd 7:0:0:0: [sdb] START_STOP FAILED
[  274.731850] sd 7:0:0:0: [sdb]  
[  274.731854] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
[  274.747153] firewire_sbp2 fw1.0: released target 7:0:0
[  499.881911] firewire_core 0000:04:00.0: rediscovered device fw0
[  501.408216] sd 8:0:0:0: [sdc] Stopping disk
[  501.440328] sd 8:0:0:0: [sdc] START_STOP FAILED
[  501.440340] sd 8:0:0:0: [sdc]  
[  501.440344] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
[  501.440448] scsi 8:0:0:0: rejecting I/O to offline device
[  501.440457] scsi 8:0:0:0: killing request
[  501.467494] firewire_sbp2 fw2.0: released target 8:0:0
[  560.108401] firewire_core 0000:04:00.0: phy config: new root=ffc1,
gap_count=5
[  560.617135] scsi host9: SBP-2 IEEE-1394
[  560.617308] firewire_core 0000:04:00.0: created device fw1: GUID
0030ffb40001656d, S400
[  562.256798] firewire_sbp2 fw1.0: logged in to LUN 0000 (0 retries)
[  562.258579] scsi 9:0:0:0: Direct-Access     OXSEMI   FWIRE CF READER  1.0 
PQ: 0 ANSI: 4
[  562.262930] sd 9:0:0:0: Attached scsi generic sg2 type 0
[  562.264425] sd 9:0:0:0: [sdb] 7831152 512-byte logical blocks: (4.00 GB/3.73
GiB)
[  562.265525] sd 9:0:0:0: [sdb] Write Protect is off
[  562.265536] sd 9:0:0:0: [sdb] Mode Sense: 11 00 00 00
[  562.266076] sd 9:0:0:0: [sdb] Cache data unavailable
[  562.266084] sd 9:0:0:0: [sdb] Assuming drive cache: write through
[  562.274617]  sdb: sdb1
[  562.281292] sd 9:0:0:0: [sdb] Attached SCSI removable disk

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



