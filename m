Message-ID: <48E7D109.40306@s5r6.in-berlin.de>
Date: Sat, 04 Oct 2008 22:24:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bug-report: get no handle with libraw1394
References: <20080930102145.GA16635@till> <48E21009.3040001@s5r6.in-berlin.de>
	<20080930132536.GA17286@till>
In-Reply-To: <20080930132536.GA17286@till>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Olaf Till wrote:
> On Tue, Sep 30, 2008 at 01:39:53PM +0200, Stefan Richter wrote:
>> Olaf Till wrote:
>>> Sep 30 09:56:16 olaf kernel: ieee1394: raw1394: /dev/raw1394 device initialized
>>> Sep 30 09:56:23 olaf kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[193]  MMIO=[fb800000-fb8007ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
>>> Sep 30 09:56:23 olaf kernel: video1394: Installed video1394 module
>>> Sep 30 09:56:24 olaf kernel: eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
>> Seems incomplete.  Please post the output of
>> grep . /sys/bus/ieee1394/devices/*/*
> 
> Here it is:
> 
> /sys/bus/ieee1394/devices/0011d8000050f9e5-0/address:0x0000fffff0000844
[...]
> /sys/bus/ieee1394/devices/0011d8000050f9e5/vendor_name_kv:Linux - ohci1394
> /sys/bus/ieee1394/devices/fw-host0/in_bus_reset:0
> /sys/bus/ieee1394/devices/fw-host0/is_busmgr:0
> /sys/bus/ieee1394/devices/fw-host0/is_cycmst:1
> /sys/bus/ieee1394/devices/fw-host0/is_irm:1
> /sys/bus/ieee1394/devices/fw-host0/is_root:1
> /sys/bus/ieee1394/devices/fw-host0/node_count:1
> /sys/bus/ieee1394/devices/fw-host0/nodes_active:1
> /sys/bus/ieee1394/devices/fw-host0/selfid_count:1
> grep: /sys/bus/ieee1394/devices/fw-host0/uevent: Permission denied

This is fine, if it was from a moment when nothing was connected to the 
bus.  So the 32bit-on-64bit bug of the raw1394 driver is still the 
primary suspect.
-- 
Stefan Richter
-=====-==--- =-=- --=--
http://arcgraph.de/sr/



