Message-ID: <48E23F35.5060908@s5r6.in-berlin.de>
Date: Tue, 30 Sep 2008 17:01:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: subject: bug-report: get no handle with libraw1394
References: <20080930102145.GA16635@till> <48E21009.3040001@s5r6.in-berlin.de>
	<20080930141843.GA17475@till>
In-Reply-To: <20080930141843.GA17475@till>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Olaf Till wrote:
> /sys/bus/ieee1394/devices/0011d8000050f9e5-0/address:0x0000fffff0000844
[...]
> /sys/bus/ieee1394/devices/fw-host0/in_bus_reset:0
> /sys/bus/ieee1394/devices/fw-host0/is_busmgr:0
> /sys/bus/ieee1394/devices/fw-host0/is_cycmst:1
> /sys/bus/ieee1394/devices/fw-host0/is_irm:1
> /sys/bus/ieee1394/devices/fw-host0/is_root:1
> /sys/bus/ieee1394/devices/fw-host0/node_count:1
> /sys/bus/ieee1394/devices/fw-host0/nodes_active:1
> /sys/bus/ieee1394/devices/fw-host0/selfid_count:1
> grep: /sys/bus/ieee1394/devices/fw-host0/uevent: Permission denied

This is OK, and I have no further idea why raw1394_new_handle would fail.
-- 
Stefan Richter
-=====-==--- =--= ====-
http://arcgraph.de/sr/



