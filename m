From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [PROBLEM] 2.6.1-mm4 ohci1394 oops
Message-ID: <20040116230459.GH1159@phunnypharm.org>
References: <20040116152441.5c73a6e7.akpm@osdl.org> <1074296690.11355.4.camel@paragon.slim>
Mime-Version: 1.0
In-Reply-To: <1074296690.11355.4.camel@paragon.slim>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 16:07:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Sat, Jan 17, 2004 at 12:44:50AM +0100, Jurgen Kramer wrote:
> With my setup (kernel 2.6.1-mm4) ohci1394 does not oops but devices are
> not seen at all.
> 
> ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[20] 
> MMIO=[feaff800-feafffff]  Max Packet=[2048]
> ohci1394: fw-host1: OHCI-1394 1.1 (PCI): IRQ=[20] 
> MMIO=[feaff000-feaff7ff]  Max Packet=[2048]
> 
> [root@paragon devices]# ls -l /sys/bus/ieee1394/devices/
> total 0
> lrwxrwxrwx    1 root     root           62 Jan 17 00:29 fw-host0 ->
> ../../../devices/pci0000:00/0000:00:1e.0/0000:02:03.0/fw-host0
> lrwxrwxrwx    1 root     root           62 Jan 17 00:29 fw-host1 ->
> ../../../devices/pci0000:00/0000:00:1e.0/0000:02:0b.2/fw-host1
> [root@paragon devices]#
> 
> Definitely something wrong here. I have two devices active. Unplugging
> cables doesn't seem to result in a proper reset normally expected.

Do you have SMP enabled? Seems this would be the case with the other
report. Do an "ps ax" and I bet one of your knodemgrd's is in D-state.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



