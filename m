Message-ID: <5329886E.50708@sakamocchi.jp>
Date: Wed, 19 Mar 2014 21:07:10 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp>	<20140317150049.746e82e1@stein>	<53279837.9000100@sakamocchi.jp>	<89d82d32-87b4-418f-8d93-64821939270c@email.android.com>
	<20140318143703.20e6ca15@stein>
In-Reply-To: <20140318143703.20e6ca15@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan and Clemens,

> Third, you can simply run
> # echo 2 > /sys/module/firewire_ohci/parameters/debug
> # tail -f /var/log/messages
> which will give you a record of all selfID-complete events, like this:
>
>      Mar 18 14:06:19 stein kernel: [337501.646922] firewire_ohci 0000:0b:00.0: 2 selfIDs, generation 6, local node ID ffc1
>      Mar 18 14:06:19 stein kernel: [337501.646979] firewire_ohci 0000:0b:00.0: selfID 0: 80458490, phy 0 [p-.] S400 gc=5 -3W L
>      Mar 18 14:06:19 stein kernel: [337501.646999] firewire_ohci 0000:0b:00.0: selfID 0: 8145cc76, phy 1 [-c-] beta gc=5 -3W Lci

I prefer to this way and did some trials. I use M-Audio Firewire 1814 
and some BeBoB based devices for this trial:
  - 1 device on a bus and reset with jujuutils
  - 2 device on the same bus and reset with jujuutils
  - 3 device on the same bus and reset with jujuutils
  - 100 times for each case

As a result, I've never see switching physical IDs by this bus reset.

This is also the same in case to call fw_schedule_bus_reset() in my driver.
...
[ 6968.146765] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 27
[ 6968.146791] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 27, 
local node ID ffc0
[ 6968.146795] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c58, phy 0 
[--p] S400 gc=63 -3W Lc
[ 6968.146799] firewire_ohci 0000:0c:06.0: selfID 0: 81458872, phy 1 
[-c.] S400 gc=5 +0W Lci
...schedule bus reset...
[ 6981.329685] firewire_core 0000:0c:06.0: refreshed device fw1
[ 6981.329719] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 28
[ 6981.329736] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 28, 
local node ID ffc0
[ 6981.329740] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c5a, phy 0 
[--p] S400 gc=63 -3W Lci
[ 6981.329744] firewire_ohci 0000:0c:06.0: selfID 0: 817f8870, phy 1 
[-c.] S400 gc=63 +0W Lc
...

Just to be sure, I also used lsfirewirephy and it also shows no change 
of node order.

For me, there is no changes of bus topology.

FYI, my host controller is:
$ lspci -vnns 0c:06.0
[sudo] password for mocchi:
0c:06.0 FireWire (IEEE 1394) [0c00]: Texas Instruments TSB43AB23 
IEEE-1394a-2000 Controller (PHY/Link) [104c:8024] (prog-if 10 [OHCI])
	Subsystem: Gigabyte Technology Co., Ltd Motherboard [1458:1000]
	Flags: bus master, medium devsel, latency 32, IRQ 18
	Memory at fb8ff000 (32-bit, non-prefetchable) [size=2K]
	Memory at fb8f8000 (32-bit, non-prefetchable) [size=16K]
	Capabilities: [44] Power Management version 2
	Kernel driver in use: firewire_ohci

It looks:
$ ./lsfirewirephy
bus 0, node 0: 080028:434502  Texas Instruments (unknown)
   Please check this web page for updated PHY IDs:
   http://code.google.com/p/jujuutils/wiki/PhyIds


Regards

Takashi Sakamoto
o-takashi@sakamocchi.jp




