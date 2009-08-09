Message-Id: <494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A7F3078.6060900@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Sun, 9 Aug 2009 17:21:25 -0400
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
	<4A7F3078.6060900@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 9, 2009, at 4:24 PM, Stefan Richter wrote:

> Interesting log.  This is the PPC box, right?  Is it a PPC-32 or -64  
> kernel?  What's the PAGE_SIZE of this kernel?

Yes. PPC-32. It is MPC8377 SOC with the 1394 part connected via PCI.

PAGE_SIZE = 4096

> I think the most likely culprit here is firewire-ohci's asynchronous  
> request receive DMA.  Actually, it partially works for you;  
> occasionally you get login status and at one point even good status  
> and data of the SCSI Inquiry request... and intermittently there is  
> garbage.  The "corrupt request received" log messages show one  
> excess quadlet inserted at the beginning.  (ffc26110 should be p- 
> >header[0].)  We need to have a look at the AR Req tasklet.

I am beginning to think that the entire stack was a little hosed when  
I got that trace. Let me provide a different one that seems to get a  
bit farther (and does not have any "ERROR - corrupt request received"  
in it):

[  506.746059] scsi7 : SBP-2 IEEE-1394
[  506.749784] firewire_sbp2: Workarounds for fw1.0: 0x2  
(firmware_revision 0x000223, model_id 0x000000)
[  506.759191] firewire_core: created device fw1: GUID  
0090a950000a03be, S400
[  507.007063] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
[  507.015446] scsi 7:0:0:0: Direct-Access-RBC WD       1600JB  
External  2.23 PQ: 0 ANSI: 4
[  507.024707] sd 7:0:0:0: Attached scsi generic sg1 type 14
[  507.030254] sd 7:0:0:0: [sdb] 312581808 512-byte logical blocks:  
(160 GB/149 GiB)
[  507.039290] sd 7:0:0:0: [sdb] Write Protect is off
[  507.047084] sd 7:0:0:0: [sdb] Write cache: enabled, read cache:  
enabled, doesn't support DPO or FUA
[  507.062524]  sdb:
[  567.569368] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  577.573345] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  577.578137] sd 7:0:0:0: Device offlined - not ready after error  
recovery
[  577.584890] sd 7:0:0:0: [sdb] Unhandled error code
[  577.589699] sd 7:0:0:0: [sdb] Result: hostbyte=0x02 driverbyte=0x00
[  577.595988] end_request: I/O error, dev sdb, sector 0
[  577.601058] Buffer I/O error on device sdb, logical block 0
[  577.606731] sd 7:0:0:0: rejecting I/O to offline device
[  577.612118] sd 7:0:0:0: rejecting I/O to offline device
[  577.617431] ldm_validate_partition_table(): Disk read failed.
[  577.623251] sd 7:0:0:0: rejecting I/O to offline device
[  577.628606] sd 7:0:0:0: rejecting I/O to offline device
[  577.633913]  unable to read partition table
[  577.638478] sd 7:0:0:0: [sdb] Attached SCSI disk

While it is hung, it looks like there was a READ Block command (from  
LBA 0), which was completed with a Status FIFO write, and then no  
activity for 58 seconds, after which we get the following transactions:
SBP Agent Reset
TEST UNIT READY ORB
SBP Agent Reset

And then SCSI gives up.

On the other hand, I have managed to get the device to attach, by  
adjusting the order in which I load the kernel modules.

If I do the following (starting with all firewire modules unloaded):

$ modprobe firewire_sbp2
$ modprobe firewire_ohci

[  304.185615] firewire_ohci: Added fw-ohci device 0000:00:0f.0, OHCI  
version 1.10
[  304.690076] firewire_core: created device fw0: GUID  
003095a2100000b0, S800
[  304.703769] scsi6 : SBP-2 IEEE-1394
[  304.707494] firewire_sbp2: Workarounds for fw1.0: 0x2  
(firmware_revision 0x000223, model_id 0x000000)
[  304.716916] firewire_core: created device fw1: GUID  
0090a950000a03be, S400
[  304.723846] firewire_core: phy config: card 0, new root=ffc2,  
gap_count=7
[  304.963327] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
[  304.971693] scsi 6:0:0:0: Direct-Access-RBC WD       1600JB  
External  2.23 PQ: 0 ANSI: 4
[  304.980950] sd 6:0:0:0: Attached scsi generic sg1 type 14
[  304.986497] sd 6:0:0:0: [sdb] 312581808 512-byte logical blocks:  
(160 GB/149 GiB)
[  304.995476] sd 6:0:0:0: [sdb] Write Protect is off
[  305.003298] sd 6:0:0:0: [sdb] Write cache: enabled, read cache:  
enabled, doesn't support DPO or FUA
[  305.018721]  sdb: sdb1 sdb2
[  305.098711] sd 6:0:0:0: [sdb] Attached SCSI disk

And then I can mount the disk. But if I detach the disk (after  
unmounting it) and reattach it, I get the behaviour listed above  
(where the process hangs as it is probing the partitions.

I don't really know what to make of this, as it doesn't really make  
too much sense that it would work once and then not again.

If I then

$ rmmod firewire_sbp2
[  870.822552] sd 7:0:0:0: [sdb] Synchronizing SCSI cache
[  870.842991] firewire_core: ERROR - corrupt request received -  
8451ecc4 ffc26110 ffc10001
[  870.851245] sd 7:0:0:0: [sdb] Stopping disk
[  901.569038] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  901.573998] firewire_core: ERROR - corrupt request received -  
8451dd8a ffc26110 ffc10001
[  932.569117] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  942.572987] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  942.577776] sd 7:0:0:0: Device offlined - not ready after error  
recovery


Best regards,

B.J. Buchalter
	





