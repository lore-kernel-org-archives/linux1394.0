Date: Tue, 30 Sep 2008 16:18:43 +0200
Subject: Re: subject: bug-report: get no handle with libraw1394
Message-ID: <20080930141843.GA17475@till>
References: <20080930102145.GA16635@till> <48E21009.3040001@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <48E21009.3040001@s5r6.in-berlin.de>
From: Olaf Till <olaf.till@uni-jena.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, Sep 30, 2008 at 01:39:53PM +0200, Stefan Richter wrote:
> Olaf Till wrote:
> > I am seeing the following problem with libraw1394:
> > 
> > the following program failes to get a handle, output is 'error' and an
> > errno of 14. BTW, 14 is EFAULT (bad address) on my system, which is
> > probably not suitable,
> [...]
> > Sep 30 09:56:16 olaf kernel: ieee1394: raw1394: /dev/raw1394 device initialized
> > Sep 30 09:56:23 olaf kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[193]  MMIO=[fb800000-fb8007ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
> > Sep 30 09:56:23 olaf kernel: video1394: Installed video1394 module
> > Sep 30 09:56:24 olaf kernel: eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
> 
> Seems incomplete.  Please post the output of
> grep . /sys/bus/ieee1394/devices/*/*

My reply did not seem to reach the list, according to the archives, so
here again is the output:

/sys/bus/ieee1394/devices/0011d8000050f9e5-0/address:0x0000fffff0000844
/sys/bus/ieee1394/devices/0011d8000050f9e5-0/ignore_driver:0
/sys/bus/ieee1394/devices/0011d8000050f9e5-0/length:0
/sys/bus/ieee1394/devices/0011d8000050f9e5-0/specifier_id:0x00005e
grep: /sys/bus/ieee1394/devices/0011d8000050f9e5-0/uevent: Permission denied
/sys/bus/ieee1394/devices/0011d8000050f9e5-0/version:0x000001
/sys/bus/ieee1394/devices/0011d8000050f9e5/bus_options:IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(2) MAX_REC(2048) MAX_ROM(2) CYC_CLK_ACC(100)
/sys/bus/ieee1394/devices/0011d8000050f9e5/capabilities:0x0083c0
/sys/bus/ieee1394/devices/0011d8000050f9e5/guid:0x0011d8000050f9e5
/sys/bus/ieee1394/devices/0011d8000050f9e5/guid_vendor_id:0x0011d8
/sys/bus/ieee1394/devices/0011d8000050f9e5/nodeid:0xffc0
/sys/bus/ieee1394/devices/0011d8000050f9e5/tlabels_allocations:6
/sys/bus/ieee1394/devices/0011d8000050f9e5/tlabels_free:64
/sys/bus/ieee1394/devices/0011d8000050f9e5/tlabels_mask:0x0000000000000000
grep: /sys/bus/ieee1394/devices/0011d8000050f9e5/uevent: Permission denied
/sys/bus/ieee1394/devices/0011d8000050f9e5/vendor_id:0x0011d8
/sys/bus/ieee1394/devices/0011d8000050f9e5/vendor_name_kv:Linux - ohci1394
/sys/bus/ieee1394/devices/fw-host0/in_bus_reset:0
/sys/bus/ieee1394/devices/fw-host0/is_busmgr:0
/sys/bus/ieee1394/devices/fw-host0/is_cycmst:1
/sys/bus/ieee1394/devices/fw-host0/is_irm:1
/sys/bus/ieee1394/devices/fw-host0/is_root:1
/sys/bus/ieee1394/devices/fw-host0/node_count:1
/sys/bus/ieee1394/devices/fw-host0/nodes_active:1
/sys/bus/ieee1394/devices/fw-host0/selfid_count:1
grep: /sys/bus/ieee1394/devices/fw-host0/uevent: Permission denied



