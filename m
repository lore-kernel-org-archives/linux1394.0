Date: Thu, 14 Jan 2010 00:25:26 +0300
From: =?windows-1251?B?yOv8/yDB4PHo7Q==?= <basinilya@gmail.com>
Message-ID: <574312453.20100114002526@gmail.com>
Subject: 2.6.32.2, kernel panic in: fwnet_write_complete
MIME-Version: 1.0
Reply-To: =?windows-1251?B?yOv8/yDB4PHo7Q==?= <basinilya@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi. I run Archlinux x86, kernel 2.6.32.2-2 is from it's repo.
The system falls to kernel panic when I copy lots of files (10Gb)
from laptop with rsync or other progs via firewire. This happens in
90% cases within 1 minute of copying.
Moving mouse or hitting keys on the keyboard make kernel panic sooner.
lesser MTU value has no effect.
I had no kernel panic yet with "-maxcpus=1" boot option.

cpu is C2D E6550
--------------------
# lspci
...
04:03.0 FireWire (IEEE 1394): Agere Systems FW322/323 (rev 70)
--------------------

traces look like this (see the screenshot: http://www.postimage.org/image.php?v=Pq1AO6Dr ):
--------------------
...
Call Trace:
 [<xxxxxxxx>] ? ip_rcv_finish+0xeb/0x390
 [<xxxxxxxx>] ? close_transaction+0xda/0xf0 [firewire_core]
 [<xxxxxxxx>] ? handle_at_packet+0xa1/0x100 [firewire_ohci]
...
EIP: [<xxxxxxxx>] fwnet_write_complete+0x2c/0x160 [firewire_net] SS:ESP 0068:f7079e40
...
--------------------




