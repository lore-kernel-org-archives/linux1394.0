From: Ben Collins <bcollins@debian.org>
Subject: Re: Another must-fix: sbp2 and firewire hard disk crashes hard.
Message-ID: <20030605175412.GF625@phunnypharm.org>
References: <1054770509.1198.79.camel@torrey.et.myrio.com> <3EDE870C.1EFA566C@digeo.com> <1054838369.1737.11.camel@torrey.et.myrio.com>
Mime-Version: 1.0
In-Reply-To: <1054838369.1737.11.camel@torrey.et.myrio.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 11:57:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Torrey Hoffman <thoffman@arnor.net>
Cc: Andrew Morton <akpm@digeo.com>, linux1394-devel@lists.sourceforge.net

> ohci1394: $Rev: 938 $ Ben Collins <bcollins@debian.org>
> PCI: Found IRQ 10 for device 02:0b.0
> PCI: Sharing IRQ 10 with 02:01.0
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[e8201000-e82017ff]  Max Packet=[2048]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040630000001c47]
> scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Logged into SBP-2 device

Somethings missing here. There should be a line saying "Node added: ..."
for the SBP-2 device itself.

Note, I've been using SBP-2 on 2.5.x from 2.5.4x up to 2.5.70+bk. I have
not had any crashes.

> eth0: Setting full-duplex based on MII#1 link partner capability of 41e1.
> Slab corruption: start=e6bc8718, expend=e6bc8777, problemat=e6bc8748
> Last user: [<e88b81cc>](free_hpsb_packet+0x2c/0x40 [ieee1394])
> Data: ************************************************D5 D6 D6 D6 01 00 00 00 ***************************************A5 
> Next: 71 F0 2C .CC 81 8B E8 71 F0 2C .....................
> slab error in check_poison_obj(): cache `hpsb_packet': object was modified after freeing
> Call Trace:
>  [<c013711b>] check_poison_obj+0x15b/0x1b0
>  [<c013731c>] slab_destroy+0x1ac/0x1c0

Any chance something else is corrupting the hpsb_packet cache? Could you
disable this slab debug checking and tell me if things work properly for
you?

I'll try enabling this same check and see if I can reproduce the slab
corruption.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



