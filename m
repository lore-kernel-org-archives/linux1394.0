Date: Sat, 23 Jun 2007 19:47:46 +0200
From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH] Implement suspend/resume PCI driver hooks.
Message-ID: <20070623174746.GA18829@suse.de>
References: <11805663954198-git-send-email-krh@redhat.com>
MIME-Version: 1.0
In-Reply-To: <11805663954198-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, May 30, Kristian Høgsberg wrote:

> It's a low-impact design, that just makes suspend/resume look like
> a bus reset to the upper level drivers, but it should be sufficient.

With 2aef469a35a273609beaa7094d5a07c1f6d75285 reverted, the sbp2 disks
are discovered again on my PowerMac G5 Dual Core.

PCI: Enabling device: (0001:03:0e.0), cmd 2
firewire_ohci: Added fw-ohci device 0001:03:0e.0, OHCI version 1.0
firewire_core: created new fw device fw0 (0 config rom retries)
scsi4 : SBP-2 IEEE-1394
firewire_core: created new fw device fw1 (0 config rom retries)
firewire_sbp2: logged in to sbp2 unit fw1.0 (0 retries)
firewire_sbp2:  - management_agent_address:    0xfffff0030000
firewire_sbp2:  - command_block_agent_address: 0xfffff0100000
firewire_sbp2:  - status write address:        0x000100000000
scsi 4:0:0:0: Direct-Access-RBC Maxtor 9 0648D3                PQ: 0 ANSI: 4
sd 4:0:0:0: [sdc] 12656448 512-byte hardware sectors (6480 MB)
sd 4:0:0:0: [sdc] Write Protect is off
sd 4:0:0:0: [sdc] Mode Sense: 11 00 00 00
sd 4:0:0:0: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
sd 4:0:0:0: [sdc] 12656448 512-byte hardware sectors (6480 MB)
sd 4:0:0:0: [sdc] Write Protect is off
sd 4:0:0:0: [sdc] Mode Sense: 11 00 00 00
sd 4:0:0:0: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
 sdc: [mac] sdc1 sdc2 sdc3 sdc4 sdc5 sdc6 sdc7 sdc8 sdc9 sdc10
sd 4:0:0:0: [sdc] Attached SCSI disk
sd 4:0:0:0: Attached scsi generic sg2 type 14


With plain Linus tree, I run into
giving up on config rom for node id %x



