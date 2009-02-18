Message-ID: <499C1D17.9010801@s5r6.in-berlin.de>
Date: Wed, 18 Feb 2009 15:37:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12725] login into firewire disk fails with 64K PAGE_SIZE
	kernel on ppc64
References: <20090218104503.9E274108041@picon.linux-foundation.org>
In-Reply-To: <20090218104503.9E274108041@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(quoting in full for linux1394-devel)

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12725
> 
> 
> ------- Comment #2 from olaf@aepfle.de  2009-02-18 01:05 -------
> this is with 2.6.27.17-SLE11_BRANCH_20090216205308_cb6936d0-ppc64:
> 
> firecontrol 0.2
> Copyright (C) 2002-2007 by Manfred Weihs <mweihs@users.sourceforge.net>
> This software comes with absolutely no warranty.
> 
> No adapter specified!
> successfully got handle
> current generation number (driver): 1
> 1 card(s) found
>   nodes on bus:  2, card name: ohci1394
> using adapter 0
> found: 2 nodes on bus, local ID is 1, IRM is 1
> current generation number (adapter): 3
> 
> entering command mode
> Type 'help' for more information!
> Command: help
> available commands:
> help                                ... display this help
> br                                  ... reset the bus
> br short                            ... reset the bus (short 1394a bus reset)
> r bus node offset size              ... read from a node
> w bus node offset size data         ... write from a node
> l bus node offset extTCode data arg ... lock a node
> p data                              ... send phy packet
> i                                   ... print information (nr. of nodes etc.)
> v                                   ... print version information
> e                                   ... exit
> 
> For bus and node arguments '.' can be used as local bus or local node.
> 
> Command: r . 0 0xfffff0000404 4
> reading from node 0, bus 1023, offset 0XFFFFF0000404 4 bytes
> read failed.
> Timeout
> Command: r . 1 0xfffff0000404 4
> reading from node 1, bus 1023, offset 0XFFFFF0000404 4 bytes
> read succeeded. Data follows (hex):
> 31 33 39 34
> Ack code: pending; Response code: complete
> Command: r . . 0xfffff0000404 4
> reading from node 1, bus 1023, offset 0XFFFFF0000404 4 bytes
> read succeeded. Data follows (hex):
> 31 33 39 34
> Ack code: pending; Response code: complete
> Command:

OK, that's what I expected.  not only ieee1394's nodemgr but also
firecontrol (via raw1394) is unable to perform transactions with the
external node.


> ------- Comment #3 from olaf@aepfle.de  2009-02-18 02:19 -------
> 2.6.29-rc5-20090218_bug476479_3f6963f1-vanilla with 64K
> 
> sharlyn:~ # dmesg | grep fire
> firewire_ohci 0001:03:0e.0: enabling device (0000 -> 0002)
> firewire_ohci: Added fw-ohci device 0001:03:0e.0, OHCI version 1.0
> firewire_core: created device fw0: GUID 000a95fffebab0e8, S800
> firewire_core: created device fw1: GUID 0010b92100519fad, S400

OK, firewire-core's equivalent to ieee1394's nodemgr is successful.

> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> firewire_sbp2: fw1.1: logged in to LUN 0000 (0 retries)
> firewire_sbp2: fw1.1: sbp2_scsi_abort
> sharlyn:~ # lsscsi 
> [0:0:0:0]    disk    ATA      ST3500320AS      SD15  /dev/sda
> [4:0:0:0]    disk    Maxtor   OneTouch II      023g  -       

Is this sbp2_scsi_abort part of an unrecoverable SCSI I/O failure? Seems
to be, since there is no /dev/sdb listed.

If so, did you check that it was repeatable, not a random one-off failure?


> ------- Comment #4 from olaf@aepfle.de  2009-02-18 02:45 -------
> same kernel with 4K 
> 
> sharlyn:~ # dmesg | grep fire
> firewire_ohci 0001:03:0e.0: enabling device (0000 -> 0002)
> firewire_ohci: Added fw-ohci device 0001:03:0e.0, OHCI version 1.0
> firewire_core: created device fw0: GUID 000a95fffebab0e8, S800
> firewire_core: created device fw1: GUID 0010b92100519fad, S400
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> firewire_sbp2: fw1.1: logged in to LUN 0000 (0 retries)
> sharlyn:~ # lsscsi 
> [0:0:0:0]    disk    ATA      ST3500320AS      SD15  /dev/sda
> [4:0:0:0]    disk    Maxtor   OneTouch II      023g  /dev/sdb
> sharlyn:~ # 

Looks better, though this also worked in the old drivers.

(Unrelated side note:  Funny that Apple configure their FireWire 800
controllers as OHCI 1.0 controllers rather than OHCI 1.1.  Evidently
they stopped to care about details.)
-- 
Stefan Richter
-=====-==--= --=- =--=-
http://arcgraph.de/sr/



