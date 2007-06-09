Message-ID: <466B1FE6.6000905@s5r6.in-berlin.de>
Date: Sat, 09 Jun 2007 23:47:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Which controllers has Juju been tested with yet? (was Re: [PATCH]
	Fix pci resume to not pass in a __be32 config rom.)
References: <11810860252987-git-send-email-krh@redhat.com>	<466A8A6E.2060007@s5r6.in-berlin.de>
	<59ad55d30706091341j607ff47aq54090b983088ee1@mail.gmail.com>
In-Reply-To: <59ad55d30706091341j607ff47aq54090b983088ee1@mail.gmail.com>
Content-Type: multipart/mixed; boundary="------------000406030206010004070005"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------000406030206010004070005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit

Kristian Høgsberg wrote:
> Has the NEC card worked for you before with the new stack?

I'm not sure.  Could be that all the time I never did a test with
fw-sbp2 over this card.  Attached is a typical log with the NEC card and
a 1394b/OXFW912 and 1394a/StorageLynx disc, respectively.  This time I
had the card in a newer SMP PC with PCI-to-CardBus adapter card, not in
the old UP notebook.  Doesn't make a difference in the symptoms.
-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/

--------------000406030206010004070005
Content-Type: text/plain;
 name="nec.txt"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="nec.txt"

# inserting the NEC CardBus card

Jun  9 22:59:06 stein pccard: CardBus card inserted into slot 0

# firewire-ohci gets loaded (there are also two other cards)

Jun  9 22:59:06 stein ACPI: PCI Interrupt 0000:02:02.0[A] -> GSI 18 (level, low) -> IRQ 17
Jun  9 22:59:06 stein firewire_ohci: Added fw-ohci device 0000:02:02.0, OHCI version 1.10
Jun  9 22:59:06 stein ACPI: PCI Interrupt 0000:05:04.0[A] -> GSI 20 (level, low) -> IRQ 21
Jun  9 22:59:06 stein firewire_ohci: Added fw-ohci device 0000:05:04.0, OHCI version 1.10
Jun  9 22:59:06 stein PCI: Enabling device 0000:06:00.0 (0000 -> 0002)
Jun  9 22:59:06 stein ACPI: PCI Interrupt 0000:06:00.0[A] -> GSI 17 (level, low) -> IRQ 18
Jun  9 22:59:06 stein PCI: Setting latency timer of device 0000:06:00.0 to 64
Jun  9 22:59:06 stein firewire_ohci: Added fw-ohci device 0000:06:00.0, OHCI version 1.0
Jun  9 22:59:06 stein firewire_core: created new fw device fw0 (0 config rom retries)
Jun  9 22:59:06 stein firewire_core: created new fw device fw1 (0 config rom retries)
Jun  9 22:59:07 stein firewire_core: created new fw device fw2 (0 config rom retries)

# plugging in a hub which wrongly has the link-on bit set in its self-id

Jun  9 23:00:30 stein firewire_core: giving up on config rom for node id ffc1

# plugging in a 1394b disk

Jun  9 23:00:43 stein firewire_core: phy config: card 2, new root=ffc0, gap_count=63
Jun  9 23:00:55 stein firewire_core: created new fw device fw3 (4 config rom retries)
Jun  9 23:00:56 stein scsi7 : SBP-2 IEEE-1394
Jun  9 23:00:56 stein firewire_sbp2: logged in to sbp2 unit fw3.0 (0 retries)
Jun  9 23:00:56 stein firewire_sbp2:  - management_agent_address:    0xfffff0030000
Jun  9 23:00:56 stein firewire_sbp2:  - command_block_agent_address: 0xfffff0100000
Jun  9 23:00:56 stein firewire_sbp2:  - status write address:        0x000100000000
Jun  9 23:00:56 stein scsi 7:0:0:0: Direct-Access-RBC ST340083 2A               3.01 PQ: 0 ANSI: 4
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] 1562845360 512-byte hardware sectors (800177 MB)
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Write Protect is off
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Mode Sense: 11 00 00 00
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] 1562845360 512-byte hardware sectors (800177 MB)
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Write Protect is off
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Mode Sense: 11 00 00 00
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun  9 23:00:56 stein sdd:<6>sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:00:56 stein ldm_validate_partition_table(): Disk read failed.
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:00:56 stein unable to read partition table
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Attached SCSI disk
Jun  9 23:00:56 stein sd 7:0:0:0: Attached scsi generic sg3 type 14
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845184
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 195355648
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845184
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 195355648
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 195355669
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 195355669
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein Buffer I/O error on device sdd, logical block 195355669
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845296
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845344
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:56 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:56 stein end_request: I/O error, dev sdd, sector 1562845352
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:57 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:57 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 32
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:58 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:58 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0

# plugging out the 1394b disk

Jun  9 23:39:47 stein firewire_core: phy config: card 2, new root=ffc1, gap_count=5
Jun  9 23:39:47 stein firewire_sbp2: management write failed, rcode 0x13
Jun  9 23:39:47 stein sd 7:0:0:0: [sdd] Synchronizing SCSI cache
Jun  9 23:39:47 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:39:47 stein firewire_sbp2: removed sbp2 unit fw3.0
Jun  9 23:39:47 stein udevd-event[22835]: run_program: exec of program '/lib/udev/hal_unmount' failed

# plugging in a 1394a disk

Jun  9 23:40:06 stein firewire_core: phy config: card 2, new root=ffc2, gap_count=7
Jun  9 23:40:06 stein scsi8 : SBP-2 IEEE-1394
Jun  9 23:40:06 stein firewire_sbp2: Workarounds for node fw3.0: 0x6 (firmware_revision 0x002800, model_id 0x001010)
Jun  9 23:40:06 stein firewire_core: created new fw device fw3 (0 config rom retries)
Jun  9 23:40:06 stein firewire_sbp2: logged in to sbp2 unit fw3.0 (0 retries)
Jun  9 23:40:06 stein firewire_sbp2:  - management_agent_address:    0xfffff0010000
Jun  9 23:40:06 stein firewire_sbp2:  - command_block_agent_address: 0xfffff0010020
Jun  9 23:40:06 stein firewire_sbp2:  - status write address:        0x000100000000
Jun  9 23:40:08 stein scsi 8:0:0:0: Direct-Access     "DViCO"  MOMOBAY CX-1     REV2 PQ: 0 ANSI: 0
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] 156301488 512-byte hardware sectors (80026 MB)
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Write Protect is off
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Mode Sense: 10 00 00 00
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Assuming drive cache: write through
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] 156301488 512-byte hardware sectors (80026 MB)
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Write Protect is off
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Mode Sense: 10 00 00 00
Jun  9 23:40:08 stein sd 8:0:0:0: [sdd] Assuming drive cache: write through
Jun  9 23:40:11 stein udevd-event[22869]: wait_for_sysfs: waiting for '/sys/devices/pci0000:00/0000:00:1e.0/0000:05:01.0/0000:06:00.0/fw3/fw3.0/host8/target8:0:0/8:0:0:0/ioerr_cnt' failed
Jun  9 23:40:38 stein sdd:<5>firewire_sbp2: sbp2_scsi_abort
Jun  9 23:40:48 stein firewire_sbp2: sbp2_scsi_abort
Jun  9 23:40:48 stein sd 8:0:0:0: scsi: Device offlined - not ready after error recovery
Jun  9 23:40:48 stein sd 8:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jun  9 23:40:48 stein end_request: I/O error, dev sdd, sector 0
Jun  9 23:40:48 stein printk: 66 messages suppressed.
Jun  9 23:40:48 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:40:48 stein sd 8:0:0:0: rejecting I/O to offline device
Jun  9 23:40:48 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:40:48 stein sd 8:0:0:0: rejecting I/O to offline device
Jun  9 23:40:48 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:40:48 stein ldm_validate_partition_table(): Disk read failed.
Jun  9 23:40:48 stein sd 8:0:0:0: rejecting I/O to offline device
Jun  9 23:40:48 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:40:48 stein sd 8:0:0:0: rejecting I/O to offline device
Jun  9 23:40:48 stein Buffer I/O error on device sdd, logical block 0
Jun  9 23:40:48 stein unable to read partition table
Jun  9 23:40:48 stein sd 8:0:0:0: [sdd] Attached SCSI disk
Jun  9 23:40:48 stein sd 8:0:0:0: Attached scsi generic sg3 type 0

--------------000406030206010004070005--



