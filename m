From: Ben Collins <bcollins@debian.org>
Subject: [FWD: PROBLEM: bad: scheduling while atomic! in IEEE1394]
Message-ID: <20021022222418.GF536@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 15:25:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

----- Forwarded message from Take Vos <Take.Vos@binary-magic.com> -----

From: Take Vos <Take.Vos@binary-magic.com>
Organization: Binary Magic
To: bcollins@debian.org
Subject: PROBLEM: bad: scheduling while atomic! in IEEE1394
X-Spam-Status: No, hits=-1.6 required=5.0 tests=PLING,PGP_SIGNATURE version=2.20
X-Spam-Level: 

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hello,

This is on a DELL Inspiron 8100. linux-2.5.44

At bootup it first gives the sleeping function warning,
but further down it gives scheduling while atomic.

Take Vos

- --------- relevant dmesg output ----------------
ohci1394: $Rev: 601 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[f6ffd800-f6ffdfff]  Max 
Packet=[2048]
Debug: sleeping function called from illegal context at mm/slab.c:1374
Call Trace:
 [<c0146d4b>] __kmem_cache_alloc+0x1db/0x1e0
 [<c02f733f>] nodemgr_add_host+0x1f/0x180
 [<c02f3a58>] highlevel_add_host+0x58/0x90
 [<c02f3285>] hpsb_add_host+0xa5/0xd0
 [<c02fb024>] ohci1394_pci_probe+0x4e4/0x610
 [<c02f8fe0>] ohci_irq_handler+0x0/0x730
 [<c021487e>] pci_device_probe+0x5e/0x70
 [<c026cf42>] bus_match+0x42/0x70
 [<c026d082>] driver_attach+0x72/0x90
 [<c026d36a>] bus_add_driver+0x6a/0xa0
 [<c026db17>] driver_register+0x57/0x70
 [<c02149ab>] pci_register_driver+0x3b/0x50
 [<c01050c3>] init+0x83/0x1b0
 [<c0105040>] init+0x0/0x1b0
 [<c01072b5>] kernel_thread_helper+0x5/0x10

video1394: Installed video1394 module
raw1394: /dev/raw1394 device initialized
bad: scheduling while atomic!
Call Trace:
 [<c011d7d2>] schedule+0x402/0x410
 [<c018a169>] make_inode_number+0xc9/0xe0
 [<c0108257>] __down+0xf7/0x1c0
 [<c02e0240>] scsi_error_handler+0x0/0x180
 [<c011d830>] default_wake_function+0x0/0x40
 [<c01085dc>] __down_failed+0x8/0xc
 [<c02dcef0>] .text.lock.hosts+0x4f/0xbf
 [<c0303e57>] sbp2_add_host+0x127/0x170
 [<c0303d30>] sbp2_add_host+0x0/0x170
 [<c02f33d5>] hl_all_hosts+0x65/0x120
 [<c0123b51>] release_console_sem+0x161/0x170
 [<c02f353b>] hpsb_register_highlevel+0xab/0xc0
 [<c0303d30>] sbp2_add_host+0x0/0x170
 [<c0303ad7>] sbp2_init+0x17/0x80
 [<c03060a5>] sbp2scsi_detect+0x5/0x10
 [<c02dc7b9>] scsi_register_host+0x39/0x220
 [<c03061a4>] sbp2_module_init+0x44/0x24a
 [<c01050c3>] init+0x83/0x1b0
 [<c0105040>] init+0x0/0x1b0
 [<c01072b5>] kernel_thread_helper+0x5/0x10

ieee1394: Host added: Node[00:1023]  GUID[324fc00001a71c10]  [Linux OHCI-1394]
scsi1 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
$Rev: 601 $ James Goodwin <jamesg@filanet.com>
SBP-2 module load options:
- - Max speed supported: S400
- - Max sectors per I/O supported: 255
- - Max outstanding commands supported: 8
- - Max outstanding commands per lun supported: 1
- - Serialized I/O (debug): no
- - Exclusive login: yes
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQE9tVKnMMlizP1UqoURAuVcAJ4m4qoW8J8uLj2fzav4O+GsTL7b6gCeIS0F
Js6ss+tTaLMfkd3BZJB6uBQ=
=yYM3
-----END PGP SIGNATURE-----


----- End forwarded message -----

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



