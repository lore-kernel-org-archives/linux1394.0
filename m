Message-ID: <47EC0E98.4010207@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 22:16:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 10342] New: Add SBP2_WORKAROUND_128K_MAX_TRANS workaround
	for Prolific PL3507 bridge
References: <bug-10342-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10342-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10342
> 
>            Summary: Add SBP2_WORKAROUND_128K_MAX_TRANS workaround for
>                     Prolific PL3507 bridge
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.24
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: lakostis@altlinux.org
> 
> 
> Latest working kernel version: N/A
> Earliest failing kernel version: N/A
> Distribution: ALT Linux Sisyphus (20071221)
> Hardware Environment: i586 system w/ AMD Athlon(tm) 64 X2 Dual Core Processor
> 3800+  ASUS M2R32-MVP motherboard 4096 RAM 2x400Gb SATA drivers.
> Software Environment: kernel-2.6.24.4 + glibc 2.5.1.
> Problem Description: Prolific PL3507 bridge without special workaround hangs
> during copying large amount of data (e.g. .avi files for example).
> Steps to reproduce: install PL3507 bridge (PATA/USB/FireWire case), start
> copying some .avi to drive inside PL3507 bridge, see the hang that looks like:
> Mar 27 01:54:46 lks kernel: sd 34:0:0:0: [sdd] Attached SCSI disk
> Mar 27 01:54:46 lks kernel: sd 34:0:0:0: Attached scsi generic sg4 type 0
> Mar 27 01:55:09 lks kernel: firewire_core: phy config: card 0, new root=ffc1,
> gap_count=5
> Mar 27 01:55:09 lks kernel: scsi35 : SBP-2 IEEE-1394
> Mar 27 01:55:09 lks kernel: firewire_core: created new fw device fw1 (0 config
> rom retries)
> Mar 27 01:55:09 lks kernel: firewire_sbp2: logged in to sbp2 unit fw1.0 (0
> retries)
> Mar 27 01:55:09 lks kernel: firewire_sbp2:  - management_agent_address:   
> 0xfffff0010000
> Mar 27 01:55:09 lks kernel: firewire_sbp2:  - command_block_agent_address:
> 0xfffff0010020
> Mar 27 01:55:09 lks kernel: firewire_sbp2:  - status write address:       
> 0x000100000000
> Mar 27 01:55:09 lks kernel: scsi 35:0:0:0: Direct-Access-RBC ST317242 A        
>             PQ: 0 ANSI: 4
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] 33683328 512-byte hardware
> sectors (17246 MB)
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Write Protect is off
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Mode Sense: 11 00 00 00
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Write cache: enabled, read
> cache: enabled, doesn't support DPO or FUA
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] 33683328 512-byte hardware
> sectors (17246 MB)
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Write Protect is off
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Mode Sense: 11 00 00 00
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Write cache: enabled, read
> cache: enabled, doesn't support DPO or FUA
> Mar 27 01:55:09 lks kernel:  sde: sde1 sde2 < sde5 >
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: [sde] Attached SCSI disk
> Mar 27 01:55:09 lks kernel: sd 35:0:0:0: Attached scsi generic sg5 type 14
> Mar 27 01:56:25 lks kernel: SGI XFS with ACLs, security attributes, realtime,
> large block numbers, no debug enabled
> Mar 27 01:56:25 lks kernel: SGI XFS Quota Management subsystem
> Mar 27 01:56:25 lks kernel: XFS mounting filesystem sde5
> Mar 27 01:56:25 lks kernel: Ending clean XFS mount for filesystem: sde5
> Mar 27 01:58:27 lks kernel: firewire_sbp2: sbp2_scsi_abort
> Mar 27 01:58:27 lks kernel: firewire_sbp2: sbp2_scsi_abort
> Mar 27 01:58:27 lks kernel: sd 35:0:0:0: rejecting I/O to offline device
> Mar 27 01:58:27 lks last message repeated 114 times
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175581
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175582
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175583
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175584
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175585
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175586
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175587
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175588
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175589
> Mar 27 01:58:27 lks kernel: Buffer I/O error on device sde5, logical block
> 1175590
> Mar 27 01:58:27 lks kernel: I/O error in filesystem ("sde5") meta-data dev sde5
> block 0xa94df4       ("xlog_iodone") error 5 buf count 11264
> Mar 27 01:58:27 lks kernel: Filesystem "sde5": Log I/O Error Detected. 
> Shutting down filesystem: sde5
> Mar 27 01:58:27 lks kernel: Please umount the filesystem, and rectify the
> problem(s)
> Mar 27 01:58:27 lks kernel: sd 35:0:0:0: rejecting I/O to offline device
> Mar 27 01:58:55 lks kernel: firewire_sbp2: management write failed, rcode 0x13
> 
> With attached patch:
> Mar 27 23:31:05 lks kernel: firewire_core: phy config: card 0, new root=ffc1,
> gap_count=5
> Mar 27 23:31:05 lks kernel: firewire_core: phy config: card 0, new root=ffc1,
> gap_count=5
> Mar 27 23:31:05 lks kernel: scsi49 : SBP-2 IEEE-1394
> Mar 27 23:31:05 lks kernel: firewire_sbp2: Workarounds for node fw1.0: 0x1
> (firmware_revision 0x012804, model_id 0x000001)
> Mar 27 23:31:05 lks kernel: firewire_core: created new fw device fw1 (0 config
> rom retries, S400)
> Mar 27 23:31:05 lks kernel: firewire_sbp2: logged in to sbp2 unit fw1.0 (0
> retries)
> Mar 27 23:31:05 lks kernel: firewire_sbp2:  - management_agent_address:   
> 0xfffff0010000
> Mar 27 23:31:05 lks kernel: firewire_sbp2:  - command_block_agent_address:
> 0xfffff0010020
> Mar 27 23:31:05 lks kernel: firewire_sbp2:  - status write address:       
> 0x000100000000
> Mar 27 23:31:05 lks kernel: scsi 49:0:0:0: Direct-Access-RBC ST317242 A        
>             PQ: 0 ANSI: 4
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] 33683328 512-byte hardware
> sectors (17246 MB)
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Write Protect is off
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Mode Sense: 11 00 00 00
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Write cache: enabled, read
> cache: enabled, doesn't support DPO or FUA
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] 33683328 512-byte hardware
> sectors (17246 MB)
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Write Protect is off
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Mode Sense: 11 00 00 00
> Mar 27 23:31:05 lks kernel: sd 49:0:0:0: [sdg] Write cache: enabled, read
> cache: enabled, doesn't support DPO or FUA
> Mar 27 23:31:05 lks kernel:  sdg: sdg1 sdg2 < sdg5 >
> 
> 
> ------- Comment #1 from lakostis@altlinux.org  2008-03-27 14:02 -------
> Created an attachment (id=15468)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=15468&action=view)
> Prolific PL3507 bridge workaround patch
> 
> 
> ------- Comment #2 from lakostis@altlinux.org  2008-03-27 14:05 -------
> I'm also checked that latest Profilic firmware(*) still need this patch.
> 
> (*) http://www.prolific.com.tw/eng/downloads.asp?ID=44
> 


If you want to comment both on the list and in bugzilla, add Cc: 
bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



