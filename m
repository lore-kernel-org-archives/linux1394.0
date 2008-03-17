Date: Mon, 17 Mar 2008 19:44:32 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080317184431.GA19110@frolo.macqel>
References: <20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
MIME-Version: 1.0
In-Reply-To: <20080314235829.GA8338@frolo.macqel>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Damien Douxchamps <ddouxcha@is.naist.jp>

Hi Stephan,
On Sat, Mar 15, 2008 at 12:58:29AM +0100, I wrote:
[...]
> I compiled 2.6.25-rc5 with a nearly allyesconfig on the same box and
> tested with gscanbus and the old stack.  gscanbus saw the the camera
> behind the two repeaters and the 80 m GOF, but coriander did not start.
> There was nothing to find in `dmesg' because of the noise made by the fact
> that all the debugging were active.
> 
> I suppressed some debugging info in the kernel .config and recompiled.
> Now gscanbus does not start anymore.

I remade my allyesconfig with an increased CONFIG_LOG_BUF_SHIFT (22 = 4M)
and managed to make gscanbus sometimes succeed to display its main window.
Now gscanbus shows the 4 nodes and I can provide the gscanbus node's infos
and all the debug info from the kernel starting with the first boot message.
gscanbus/transactions and coriander do not work.

Best regards

Philippe

gscanbus info :
	SelfID Info
	-----------
	Physical ID: 0
	Link active: Yes
	Gap Count: 63
	PHY Speed: S400
	PHY Delay: <=144ns
	IRM Capable: No
	Power Class: -6W
	Port 0: Connected to parent node
	Init. reset: Yes

	CSR ROM Info
	------------
	GUID: 0x00B09D01006E528D
	Node Capabilities: 0x000083C0
	Vendor ID: 0x0000B09D
	Unit Spec ID: 0x0000A02D
	Unit SW Version: 0x00000102
	Model ID: 0x00000001
	Nr. Textual Leafes: 1

	Vendor:  Point Grey Research Inc.
	Textual Leafes: 
	Point Grey Research

	AV/C Subunits
	-------------
	N/A

	SelfID Info
	-----------
	Physical ID: 1
	Link active: No
	Gap Count: 63
	PHY Speed: Unknown
	PHY Delay: <=144ns
	IRM Capable: No
	Power Class: -1W
	Port 0: Connected to child node
	Port 1: Not connected
	Port 2: Connected to parent node
	Init. reset: No

	CSR ROM Info
	------------
	GUID: 0x0000000000000000
	Node Capabilities: 0x00000000
	Vendor ID: 0x00000000
	Unit Spec ID: 0x00000000
	Unit SW Version: 0x00000000
	Model ID: 0x00000000
	Nr. Textual Leafes: 0

	Vendor: (null)
	Textual Leafes: 

	AV/C Subunits
	-------------
	N/A

	SelfID Info
	-----------
	Physical ID: 2
	Link active: No
	Gap Count: 63
	PHY Speed: Unknown
	PHY Delay: <=144ns
	IRM Capable: No
	Power Class: -1W
	Port 0: Connected to parent node
	Port 1: Not connected
	Port 2: Connected to child node
	Init. reset: No

	CSR ROM Info
	------------
	GUID: 0x0000000000000000
	Node Capabilities: 0x00000000
	Vendor ID: 0x00000000
	Unit Spec ID: 0x00000000
	Unit SW Version: 0x00000000
	Model ID: 0x00000000
	Nr. Textual Leafes: 0

	Vendor: (null)
	Textual Leafes: 

	AV/C Subunits
	-------------
	N/A

	SelfID Info
	-----------
	Physical ID: 0
	Link active: Yes
	Gap Count: 63
	PHY Speed: S400
	PHY Delay: <=144ns
	IRM Capable: No
	Power Class: -6W
	Port 0: Connected to parent node
	Init. reset: Yes

	CSR ROM Info
	------------
	GUID: 0x00B09D01006E528D
	Node Capabilities: 0x000083C0
	Vendor ID: 0x0000B09D
	Unit Spec ID: 0x0000A02D
	Unit SW Version: 0x00000102
	Model ID: 0x00000001
	Nr. Textual Leafes: 1

	Vendor:  Point Grey Research Inc.
	Textual Leafes: 
	Point Grey Research

	AV/C Subunits
	-------------
	N/A

dmesg | grep 1394
	[    0.321036] kobject: 'ieee1394' (f7d84a80): kobject_add_internal: parent: 'module', set: 'module'
	[    0.321063] kobject: 'ieee1394' (f7d84a80): kobject_uevent_env
	[    0.321074] kobject: 'ieee1394' (f7d84a80): fill_kobj_path: path = '/module/ieee1394'
	[    0.321312] kobject: 'ohci1394' (f7d84bd0): kobject_add_internal: parent: 'module', set: 'module'
	[    0.321332] kobject: 'ohci1394' (f7d84bd0): kobject_uevent_env
	[    0.321342] kobject: 'ohci1394' (f7d84bd0): fill_kobj_path: path = '/module/ohci1394'
	[    0.321601] kobject: 'eth1394' (f7d84d20): kobject_add_internal: parent: 'module', set: 'module'
	[    0.321621] kobject: 'eth1394' (f7d84d20): kobject_uevent_env
	[    0.321631] kobject: 'eth1394' (f7d84d20): fill_kobj_path: path = '/module/eth1394'
	[   29.813948] device: 'ttySLP3': device_add
	[   30.913940] bus: 'platform': really_probe: bound device serial8250.4 to driver serial8250
	[   94.113946] kobject: 'drivers' (f73c8d90): kobject_add_internal: parent: 'megaraid', set: '<NULL>'
	[   94.513947] kobject: 'ses' (f6c23f00): kobject_uevent_env
	[   99.532450] kobject: 'ieee1394' (f6c6a3b8): kobject_add_internal: parent: 'bus', set: 'bus'
	[   99.534259] kobject: 'ieee1394' (f6c6a3b8): kobject_uevent_env
	[   99.538247] kobject: 'ieee1394' (f6c6a3b8): fill_kobj_path: path = '/bus/ieee1394'
	[   99.542326] kobject: 'devices' (f6c20ec8): kobject_add_internal: parent: 'ieee1394', set: '<NULL>'
	[   99.554241] kobject: 'drivers' (f6c20f58): kobject_add_internal: parent: 'ieee1394', set: '<NULL>'
	[   99.562244] bus: 'ieee1394': registered
	[   99.564415] device class 'ieee1394_host': registering
	[   99.566242] kobject: 'ieee1394_host' (c1d26038): kobject_add_internal: parent: 'class', set: 'class'
	[   99.570253] kobject: 'ieee1394_host' (c1d26038): kobject_uevent_env
	[   99.572431] kobject: 'ieee1394_host' (c1d26038): fill_kobj_path: path = '/class/ieee1394_host'
	[   99.574323] device class 'ieee1394_protocol': registering
	[   99.578244] kobject: 'ieee1394_protocol' (f6c256c0): kobject_add_internal: parent: 'class', set: 'class'
	[   99.582261] kobject: 'ieee1394_protocol' (f6c256c0): kobject_uevent_env
	[   99.586251] kobject: 'ieee1394_protocol' (f6c256c0): fill_kobj_path: path = '/class/ieee1394_protocol'
	[   99.590319] device class 'ieee1394_node': registering
	[   99.592489] kobject: 'ieee1394_node' (c1d26328): kobject_add_internal: parent: 'class', set: 'class'
	[   99.594247] kobject: 'ieee1394_node' (c1d26328): kobject_uevent_env
	[   99.598266] kobject: 'ieee1394_node' (c1d26328): fill_kobj_path: path = '/class/ieee1394_node'
	[   99.602318] device class 'ieee1394': registering
	[   99.604487] kobject: 'ieee1394' (c1d26488): kobject_add_internal: parent: 'class', set: 'class'
	[   99.606249] kobject: 'ieee1394' (c1d26488): kobject_uevent_env
	[   99.608420] kobject: 'ieee1394' (c1d26488): fill_kobj_path: path = '/class/ieee1394'
	[   99.610334] bus: 'ieee1394': add driver nodemgr
	[   99.620442] kobject: 'nodemgr' (f6d53780): fill_kobj_path: path = '/bus/ieee1394/drivers/nodemgr'
	[   99.642321] bus: 'pci': add driver ohci1394
	[   99.644489] kobject: 'ohci1394' (f6d53960): kobject_add_internal: parent: 'drivers', set: 'drivers'
	[   99.646267] bus: 'pci': driver_probe_device: matched device 0000:01:04.0 with driver ohci1394
	[   99.650264] bus: 'pci': really_probe: probing driver ohci1394 with device 0000:01:04.0
	[   99.666255] PM: Adding info for ieee1394:fw-host0
	[   99.668421] bus: 'ieee1394': add device fw-host0
	[   99.682250] kobject: 'fw-host0' (f73ae338): kobject_add_internal: parent: 'ieee1394_host', set: 'devices'
	[   99.690258] kobject: 'fw-host0' (f73ae338): fill_kobj_path: path = '/class/ieee1394_host/fw-host0'
	[   99.705095] ohci1394: fw-host0: Remapped memory spaces reg 0xf8d4e000
	[   99.706344] ohci1394: fw-host0: Soft reset finished
	[   99.759226] ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
	[   99.762255] ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
	[   99.768255] ohci1394: fw-host0: Receive DMA ctx=0 initialized
	[   99.770254] ohci1394: fw-host0: Receive DMA ctx=0 initialized
	[   99.772423] ohci1394: fw-host0: Transmit DMA ctx=0 initialized
	[   99.774254] ohci1394: fw-host0: Transmit DMA ctx=1 initialized
	[   99.778255] ohci1394: fw-host0: physUpperBoundOffset=00000000
	[   99.780427] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[3]  MMIO=[dae00000-dae007ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
	[   99.794267] ieee1394: CSR: setting expire to 25, HZ=250
	[   99.796477] driver: '0000:01:04.0': driver_bound: bound to device 'ohci1394'
	[   99.798256] bus: 'pci': really_probe: bound device 0000:01:04.0 to driver ohci1394
	[   99.802287] kobject: 'drivers' (f6d40a80): kobject_add_internal: parent: 'ohci1394', set: '<NULL>'
	[   99.806265] kobject: 'ohci1394' (f6d53960): kobject_uevent_env
	[   99.810280] kobject: 'ohci1394' (f6d53960): fill_kobj_path: path = '/bus/pci/drivers/ohci1394'
	[   99.814356] device: 'video1394-0': device_add
	[   99.816523] kobject: 'video1394-0' (f6c259a8): kobject_add_internal: parent: 'ieee1394_protocol', set: 'devices'
	[   99.818268] PM: Adding info for No Bus:video1394-0
	[   99.822258] kobject: 'video1394-0' (f6c259a8): kobject_uevent_env
	[   99.824437] kobject: 'video1394-0' (f6c259a8): fill_kobj_path: path = '/class/ieee1394_protocol/video1394-0'
	[   99.826336] bus: 'ieee1394': add driver video1394
	[   99.830259] kobject: 'video1394' (f6d53f00): kobject_add_internal: parent: 'drivers', set: 'drivers'
	[   99.834282] kobject: 'video1394' (f6d53f00): kobject_uevent_env
	[   99.838266] kobject: 'video1394' (f6d53f00): fill_kobj_path: path = '/bus/ieee1394/drivers/video1394'
	[   99.842337] video1394: Installed video1394 module
	[   99.844507] device: 'raw1394': device_add
	[   99.846260] kobject: 'raw1394' (f6c25bd8): kobject_add_internal: parent: 'ieee1394_protocol', set: 'devices'
	[   99.850284] PM: Adding info for No Bus:raw1394
	[   99.852452] kobject: 'raw1394' (f6c25bd8): kobject_uevent_env
	[   99.854267] kobject: 'raw1394' (f6c25bd8): fill_kobj_path: path = '/class/ieee1394_protocol/raw1394'
	[   99.858337] ieee1394: raw1394: /dev/raw1394 device initialized
	[   99.862260] bus: 'ieee1394': add driver raw1394
	[   99.864432] kobject: 'raw1394' (f6d6b000): kobject_add_internal: parent: 'drivers', set: 'drivers'
	[   99.866290] kobject: 'raw1394' (f6d6b000): kobject_uevent_env
	[   99.870268] kobject: 'raw1394' (f6d6b000): fill_kobj_path: path = '/bus/ieee1394/drivers/raw1394'
	[   99.874341] bus: 'ieee1394': add driver sbp2
	[   99.880446] kobject: 'sbp2' (f6d6b0f0): fill_kobj_path: path = '/bus/ieee1394/drivers/sbp2'
	[   99.882354] NOTE: The dv1394 driver is unsupported and may be removed in a future Linux release. Use raw1394 instead.
	[   99.886265] device: 'dv1394-0': device_add
	[   99.890278] kobject: 'dv1394-0' (f6c25e08): kobject_add_internal: parent: 'ieee1394_protocol', set: 'devices'
	[   99.894272] PM: Adding info for No Bus:dv1394-0
	[   99.896437] kobject: 'dv1394-0' (f6c25e08): kobject_uevent_env
	[   99.898271] kobject: 'dv1394-0' (f6c25e08): fill_kobj_path: path = '/class/ieee1394_protocol/dv1394-0'
	[   99.902352] bus: 'ieee1394': add driver dv1394
	[   99.906263] kobject: 'dv1394' (f6d6b1e0): kobject_add_internal: parent: 'drivers', set: 'drivers'
	[   99.910286] kobject: 'dv1394' (f6d6b1e0): kobject_uevent_env
	[   99.912461] kobject: 'dv1394' (f6d6b1e0): fill_kobj_path: path = '/bus/ieee1394/drivers/dv1394'
	[   99.943287] eth1394: eth1: IPv4 over IEEE 1394 (fw-host0)
	[   99.946313] ohci1394: fw-host0: ohci_iso_recv_init: packet-per-buffer mode, DMA buffer is 16 pages (65536 bytes), using 16 blocks, buf_stride 4096, block_irq_interval 1
	[   99.950287] bus: 'ieee1394': add driver eth1394
	[   99.952456] kobject: 'eth1394' (f6d6b3c0): kobject_add_internal: parent: 'drivers', set: 'drivers'
	[   99.954274] kobject: 'eth1394' (f6d6b3c0): kobject_uevent_env
	[   99.958274] kobject: 'eth1394' (f6d6b3c0): fill_kobj_path: path = '/bus/ieee1394/drivers/eth1394'
	[  100.884341] ohci1394: fw-host0: IntEvent: 00030010
	[  100.886320] ohci1394: fw-host0: irq_handler: Bus reset requested
	[  100.886320] ohci1394: fw-host0: Cancel request received
	[  100.886320] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[  100.886320] ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
	[  100.886320] ohci1394: fw-host0: SelfID packet 0x807f8680 received
	[  100.886321] ieee1394: Including SelfID 0x80867f80
	[  100.886321] ohci1394: fw-host0: SelfID packet 0x817f8c96 received
	[  100.886321] ieee1394: Including SelfID 0x968c7f81
	[  100.886321] ohci1394: fw-host0: SelfID for this node is 0x817f8c96
	[  100.886321] ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
	[  100.886321] ieee1394: Including SelfID 0xd8c43f82
	[  100.886321] ohci1394: fw-host0: SelfID packet 0x833fc4dc received
	[  100.886321] ieee1394: Including SelfID 0xdcc43f83
	[  100.886321] ohci1394: fw-host0: SelfID complete
	[  100.886321] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[  100.886321] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
	[  100.886321] ieee1394: NodeMgr: Processing reset for host 0
	[  100.886325] ohci1394: fw-host0: Single packet rcv'd
	[  100.888492] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[  101.170346] ieee1394: send packet at S800: ffc30140 ffc1ffff f0000408
	[  101.172608] ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=0, tcode=0x4, speed=3
	[  101.174339] ohci1394: fw-host0: Starting transmit DMA ctx=0
	[  117.139425] bus: 'isa': add driver opl3sa2
	[  117.691394] kobject: 'opl3sa2.15' (f6fcf548): kobject_add_internal: parent: 'isa', set: 'devices'
	[  117.971394] kobject: 'opl3sa2.22' (f6fcf548): calling ktype release
	[  118.139404] PM: Removing info for isa:opl3sa2.27
	[  119.139476] kobject: 'SC-6000.21' (f6fcf548): fill_kobj_path: path = '/devices/isa/SC-6000.21'
	[  123.713940] kobject: 'cs4231.13' (f6fcf548): fill_kobj_path: path = '/devices/isa/cs4231.13'
	[  123.813947] kobject: 'cs4231.16' (f6fcf548): kobject_add_internal: parent: 'isa', set: 'devices'
	[  148.139469] kobject: 'wavefront.4' (f6fd90e8): fill_kobj_path: path = '/devices/isa/wavefront.4'
	[  154.714462] kobject: 'ieee1394' (f6c6a3b8): kobject_uevent_env
	[  154.716638] kobject: 'ieee1394' (f6c6a3b8): fill_kobj_path: path = '/bus/ieee1394'
	[  154.717750] kobject: 'dv1394' (f6d6b1e0): kobject_uevent_env
	[  154.719929] kobject: 'dv1394' (f6d6b1e0): fill_kobj_path: path = '/bus/ieee1394/drivers/dv1394'
	[  154.725958] kobject: 'eth1394' (f6d6b3c0): kobject_uevent_env
	[  154.728136] kobject: 'eth1394' (f6d6b3c0): fill_kobj_path: path = '/bus/ieee1394/drivers/eth1394'
	[  154.733709] kobject: 'nodemgr' (f6d53780): fill_kobj_path: path = '/bus/ieee1394/drivers/nodemgr'
	[  154.738683] kobject: 'raw1394' (f6d6b000): kobject_uevent_env
	[  154.741709] kobject: 'raw1394' (f6d6b000): fill_kobj_path: path = '/bus/ieee1394/drivers/raw1394'
	[  154.749709] kobject: 'sbp2' (f6d6b0f0): fill_kobj_path: path = '/bus/ieee1394/drivers/sbp2'
	[  154.754682] kobject: 'video1394' (f6d53f00): kobject_uevent_env
	[  154.757711] kobject: 'video1394' (f6d53f00): fill_kobj_path: path = '/bus/ieee1394/drivers/video1394'
	[  156.882817] kobject: 'ohci1394' (f6d53960): kobject_uevent_env
	[  156.884993] kobject: 'ohci1394' (f6d53960): fill_kobj_path: path = '/bus/pci/drivers/ohci1394'
	[  157.139470] kobject: 'pata_optidma' (f6c7ac30): kobject_uevent_env
	[  161.890157] kobject: 'fw-host0' (f73ae338): fill_kobj_path: path = '/class/ieee1394_host/fw-host0'
	[  161.899178] kobject: 'dv1394-0' (f6c25e08): kobject_uevent_env
	[  161.902159] kobject: 'dv1394-0' (f6c25e08): fill_kobj_path: path = '/class/ieee1394_protocol/dv1394-0'
	[  161.907661] kobject: 'raw1394' (f6c25bd8): kobject_uevent_env
	[  161.910160] kobject: 'raw1394' (f6c25bd8): fill_kobj_path: path = '/class/ieee1394_protocol/raw1394'
	[  161.915432] kobject: 'video1394-0' (f6c259a8): kobject_uevent_env
	[  161.918160] kobject: 'video1394-0' (f6c259a8): fill_kobj_path: path = '/class/ieee1394_protocol/video1394-0'
	[  174.139411] kobject: 'ttySL87' (f7110778): kobject_uevent_env
	[ 1223.927128] raw1394:read_request called
	[ 1223.927138] ieee1394: send packet local: ffc10140 ffc1ffff f0000200
	[ 1223.927143] ieee1394: received packet: ffc10140 ffc1ffff f0000200
	[ 1223.927151] ieee1394: send packet local: ffc10160 ffc10000 00000000 e6e0ed4d
	[ 1223.927156] ieee1394: received packet: ffc10160 ffc10000 00000000 e6e0ed4d
	[ 1223.960783] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
	[ 1223.960793] ieee1394: send packet at S100: 01800000 fe7fffff
	[ 1223.960800] ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
	[ 1224.019721] raw1394:read_request called
	[ 1224.019732] ieee1394: send packet local: ffc10540 ffc1ffff f0001000
	[ 1224.019737] ieee1394: received packet: ffc10540 ffc1ffff f0001000
	[ 1224.019744] ieee1394: send packet local: ffc10560 ffc10000 00000000 1be60600
	[ 1224.019750] ieee1394: received packet: ffc10560 ffc10000 00000000 1be60600
	[ 1224.020996] raw1394:read_request called
	[ 1224.021006] ieee1394: send packet local: ffc10940 ffc1ffff f0001004
	[ 1224.021011] ieee1394: received packet: ffc10940 ffc1ffff f0001004
	[ 1224.021017] ieee1394: send packet local: ffc10960 ffc10000 00000000 01000000
	[ 1224.021022] ieee1394: received packet: ffc10960 ffc10000 00000000 01000000
	[ 1224.021956] raw1394:read_request called
	[ 1224.021965] ieee1394: send packet local: ffc10d40 ffc1ffff f0001008
	[ 1224.021970] ieee1394: received packet: ffc10d40 ffc1ffff f0001008
	[ 1224.021976] ieee1394: send packet local: ffc10d60 ffc10000 00000000 04000400
	[ 1224.021981] ieee1394: received packet: ffc10d60 ffc10000 00000000 04000400
	[ 1224.022848] raw1394:read_request called
	[ 1224.022857] ieee1394: send packet local: ffc11150 ffc1ffff f000100c 00100000
	[ 1224.022862] ieee1394: received packet: ffc11150 ffc1ffff f000100c 00100000
	[ 1224.022869] ieee1394: send packet local: ffc11170 ffc10000 00000000 00100000
	[ 1224.022874] ieee1394: received packet: ffc11170 ffc10000 00000000 00100000
	[ 1224.023756] raw1394:read_request called
	[ 1224.023764] ieee1394: send packet at S400: ffc00140 ffc1ffff f0000400
	[ 1224.023772] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
	[ 1231.749255] ohci1394: fw-host0: Get PHY Reg timeout [0x05008100/0x00000000/100]
	[ 1231.753256] ohci1394: fw-host0: Set PHY Reg timeout [0x050041c0/0x00004000/100]
	[ 1231.767388] raw1394:read_request called
	[ 1231.767397] ieee1394: send packet at S400: ffc00540 ffc1ffff f0000400
	[ 1231.767405] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
	[ 1322.422944] ohci1394: fw-host0: IntEvent: 00020010
	[ 1322.422944] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1322.422944] ohci1394: fw-host0: Cancel request received
	[ 1322.422944] ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
	[ 1322.422944] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1322.422944] ohci1394: fw-host0: IntEvent: 00010001
	[ 1322.422944] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00000011
	[ 1322.422944] ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
	[ 1322.422944] ohci1394: fw-host0: SelfID packet 0x80408c56 received
	[ 1322.422944] ieee1394: Including SelfID 0x568c4080
	[ 1322.422944] ohci1394: fw-host0: SelfID for this node is 0x80408c56
	[ 1322.422944] ohci1394: fw-host0: SelfID complete
	[ 1322.422944] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1322.422944] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
	[ 1322.422944] ieee1394: NodeMgr: Processing reset for host 0
	[ 1322.422944] ohci1394: fw-host0: Single packet rcv'd
	[ 1322.422944] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1322.422944] ohci1394: fw-host0: Single packet rcv'd
	[ 1322.422944] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1322.634967] ieee1394: send packet at S100: 003c0000 ffc3ffff
	[ 1322.634978] ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
	[ 1322.634983] ohci1394: fw-host0: Starting transmit DMA ctx=0
	[ 1322.634998] ohci1394: fw-host0: IntEvent: 00000001
	[ 1322.635002] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
	[ 1322.635006] ohci1394: fw-host0: Packet sent to node 60 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
	[ 1322.635022] ieee1394: send packet local: ffc00940 ffc0ffff f0000400
	[ 1322.635027] ieee1394: received packet: ffc00940 ffc0ffff f0000400
	[ 1322.635035] ieee1394: send packet local: ffc00960 ffc00000 00000000 89c90404
	[ 1322.635040] ieee1394: received packet: ffc00960 ffc00000 00000000 89c90404
	[ 1322.636317] ieee1394: send packet local: ffc00d40 ffc0ffff f0000404
	[ 1322.636326] ieee1394: received packet: ffc00d40 ffc0ffff f0000404
	[ 1322.636333] ieee1394: send packet local: ffc00d60 ffc00000 00000000 34393331
	[ 1322.636337] ieee1394: received packet: ffc00d60 ffc00000 00000000 34393331
	[ 1322.636353] ieee1394: send packet local: ffc01140 ffc0ffff f0000408
	[ 1322.636357] ieee1394: received packet: ffc01140 ffc0ffff f0000408
	[ 1322.636361] ieee1394: send packet local: ffc01160 ffc00000 00000000 32a264e0
	[ 1322.636366] ieee1394: received packet: ffc01160 ffc00000 00000000 32a264e0
	[ 1322.636380] ieee1394: send packet local: ffc01540 ffc0ffff f000040c
	[ 1322.636384] ieee1394: received packet: ffc01540 ffc0ffff f000040c
	[ 1322.636388] ieee1394: send packet local: ffc01560 ffc00000 00000000 05bd3000
	[ 1322.636393] ieee1394: received packet: ffc01560 ffc00000 00000000 05bd3000
	[ 1322.636407] ieee1394: send packet local: ffc01940 ffc0ffff f0000410
	[ 1322.636411] ieee1394: received packet: ffc01940 ffc0ffff f0000410
	[ 1322.636415] ieee1394: send packet local: ffc01960 ffc00000 00000000 13e30315
	[ 1322.636420] ieee1394: received packet: ffc01960 ffc00000 00000000 13e30315
	[ 1322.636440] ieee1394: send packet local: ffc01d50 ffc0ffff f0000400 04000000
	[ 1322.636444] ieee1394: received packet: ffc01d50 ffc0ffff f0000400 04000000
	[ 1322.636457] ieee1394: send packet local: ffc01d70 ffc00000 00000000 04000000
	[ 1322.636463] ieee1394: received packet: ffc01d70 ffc00000 00000000 04000000
	[ 1322.636519] PM: Adding info for ieee1394:0030bd051503e313
	[ 1322.636521] bus: 'ieee1394': add device 0030bd051503e313
	[ 1322.636573] kobject: '0030bd051503e313' (f49fca24): kobject_add_internal: parent: 'ieee1394_node', set: 'devices'
	[ 1322.636605] kobject: '0030bd051503e313' (f49fca24): fill_kobj_path: path = '/class/ieee1394_node/0030bd051503e313'
	[ 1322.636638] ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
	[ 1322.636641] ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0030bd051503e313]
	[ 1322.636679] PM: Adding info for ieee1394:0030bd051503e313-0
	[ 1322.636681] bus: 'ieee1394': add device 0030bd051503e313-0
	[ 1322.636716] bus: 'ieee1394': driver_probe_device: matched device 0030bd051503e313-0 with driver eth1394
	[ 1322.636718] bus: 'ieee1394': really_probe: probing driver eth1394 with device 0030bd051503e313-0
	[ 1322.636729] driver: '0030bd051503e313-0': driver_bound: bound to device 'eth1394'
	[ 1322.636732] bus: 'ieee1394': really_probe: bound device 0030bd051503e313-0 to driver eth1394
	[ 1322.636738] kobject: '0030bd051503e313-0' (f49fce58): kobject_add_internal: parent: 'ieee1394', set: 'devices'
	[ 1322.636769] kobject: '0030bd051503e313-0' (f49fce58): fill_kobj_path: path = '/class/ieee1394/0030bd051503e313-0'
	[ 1324.360286] ohci1394: fw-host0: IntEvent: 00020010
	[ 1324.360291] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1324.360294] ohci1394: fw-host0: Cancel request received
	[ 1324.360301] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1324.360317] ohci1394: fw-host0: IntEvent: 00010000
	[ 1324.360321] ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
	[ 1324.360324] ohci1394: fw-host0: SelfID packet 0x807f8680 received
	[ 1324.360326] ieee1394: Including SelfID 0x80867f80
	[ 1324.360328] ohci1394: fw-host0: SelfID packet 0x81408c94 received
	[ 1324.360331] ieee1394: Including SelfID 0x948c4081
	[ 1324.360333] ohci1394: fw-host0: SelfID for this node is 0x81408c94
	[ 1324.360335] ohci1394: fw-host0: SelfID packet 0x823fc4da received
	[ 1324.360337] ieee1394: Including SelfID 0xdac43f82
	[ 1324.360339] ohci1394: fw-host0: SelfID complete
	[ 1324.360344] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1324.360347] ieee1394: SelfIDs failed root check
	[ 1324.360349] ieee1394: Error in SelfID stage, resetting
	[ 1324.362350] ohci1394: fw-host0: IntEvent: 00030010
	[ 1324.362352] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1324.362353] ohci1394: fw-host0: Cancel request received
	[ 1324.362359] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1324.362363] ohci1394: fw-host0: SelfID interrupt received (phyid 0, not root)
	[ 1324.362366] ohci1394: fw-host0: SelfID packet 0x80408c96 received
	[ 1324.362368] ieee1394: Including SelfID 0x968c4080
	[ 1324.362369] ohci1394: fw-host0: SelfID for this node is 0x80408c96
	[ 1324.362371] ohci1394: fw-host0: SelfID packet 0x817f8680 received
	[ 1324.362373] ieee1394: Including SelfID 0x80867f81
	[ 1324.362374] ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
	[ 1324.362376] ieee1394: Including SelfID 0xd8c43f82
	[ 1324.362378] ohci1394: fw-host0: SelfID packet 0x833fc4dc received
	[ 1324.362380] ieee1394: Including SelfID 0xdcc43f83
	[ 1324.362381] ohci1394: fw-host0: SelfID complete
	[ 1324.362386] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1324.362389] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
	[ 1324.362486] ieee1394: NodeMgr: Processing reset for host 0
	[ 1324.362500] ohci1394: fw-host0: Single packet rcv'd
	[ 1324.362502] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1324.362503] ohci1394: fw-host0: Single packet rcv'd
	[ 1324.362505] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1324.575091] ieee1394: send packet at S800: ffc30540 ffc0ffff f0000408
	[ 1324.575102] ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=1, tcode=0x4, speed=3
	[ 1324.575108] ohci1394: fw-host0: Starting transmit DMA ctx=0
	[ 1324.936799] ohci1394: fw-host0: IntEvent: 00020010
	[ 1324.936804] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1324.936807] ohci1394: fw-host0: Cancel request received
	[ 1324.936811] ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
	[ 1324.936818] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1324.936829] ohci1394: fw-host0: Single packet rcv'd
	[ 1324.936831] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1324.936847] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
	[ 1324.936973] ohci1394: fw-host0: IntEvent: 00010000
	[ 1324.936976] ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
	[ 1324.936979] ohci1394: fw-host0: SelfID packet 0x807f8c56 received
	[ 1324.936981] ieee1394: Including SelfID 0x568c7f80
	[ 1324.936983] ohci1394: fw-host0: SelfID for this node is 0x807f8c56
	[ 1324.936985] ohci1394: fw-host0: SelfID complete
	[ 1324.936990] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1324.936993] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
	[ 1324.937090] ieee1394: NodeMgr: Processing reset for host 0
	[ 1325.147135] ieee1394: send packet local: ffc02140 ffc0ffff f0000400
	[ 1325.147143] ieee1394: received packet: ffc02140 ffc0ffff f0000400
	[ 1325.147151] ieee1394: send packet local: ffc02160 ffc00000 00000000 89c90404
	[ 1325.147157] ieee1394: received packet: ffc02160 ffc00000 00000000 89c90404
	[ 1325.147177] ieee1394: send packet local: ffc02540 ffc0ffff f0000404
	[ 1325.147182] ieee1394: received packet: ffc02540 ffc0ffff f0000404
	[ 1325.147187] ieee1394: send packet local: ffc02560 ffc00000 00000000 34393331
	[ 1325.147193] ieee1394: received packet: ffc02560 ffc00000 00000000 34393331
	[ 1325.147210] ieee1394: send packet local: ffc02940 ffc0ffff f0000408
	[ 1325.147215] ieee1394: received packet: ffc02940 ffc0ffff f0000408
	[ 1325.147220] ieee1394: send packet local: ffc02960 ffc00000 00000000 32a264e0
	[ 1325.147226] ieee1394: received packet: ffc02960 ffc00000 00000000 32a264e0
	[ 1325.147243] ieee1394: send packet local: ffc02d40 ffc0ffff f000040c
	[ 1325.147247] ieee1394: received packet: ffc02d40 ffc0ffff f000040c
	[ 1325.147252] ieee1394: send packet local: ffc02d60 ffc00000 00000000 05bd3000
	[ 1325.147258] ieee1394: received packet: ffc02d60 ffc00000 00000000 05bd3000
	[ 1325.147280] ieee1394: send packet local: ffc03140 ffc0ffff f0000410
	[ 1325.147284] ieee1394: received packet: ffc03140 ffc0ffff f0000410
	[ 1325.147288] ieee1394: send packet local: ffc03160 ffc00000 00000000 13e30315
	[ 1325.147293] ieee1394: received packet: ffc03160 ffc00000 00000000 13e30315
	[ 1325.147314] ieee1394: send packet local: ffc03550 ffc0ffff f0000400 04000000
	[ 1325.147318] ieee1394: received packet: ffc03550 ffc0ffff f0000400 04000000
	[ 1325.147331] ieee1394: send packet local: ffc03570 ffc00000 00000000 04000000
	[ 1325.147337] ieee1394: received packet: ffc03570 ffc00000 00000000 04000000
	[ 1327.571988] ohci1394: fw-host0: IntEvent: 00020010
	[ 1327.571993] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1327.571996] ohci1394: fw-host0: Cancel request received
	[ 1327.572003] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1327.572018] ohci1394: fw-host0: IntEvent: 00010000
	[ 1327.572022] ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
	[ 1327.572025] ohci1394: fw-host0: SelfID packet 0x807f8680 received
	[ 1327.572027] ieee1394: Including SelfID 0x80867f80
	[ 1327.572029] ohci1394: fw-host0: SelfID packet 0x817f8c94 received
	[ 1327.572031] ieee1394: Including SelfID 0x948c7f81
	[ 1327.572033] ohci1394: fw-host0: SelfID for this node is 0x817f8c94
	[ 1327.572036] ohci1394: fw-host0: SelfID packet 0x823fc4da received
	[ 1327.572038] ieee1394: Including SelfID 0xdac43f82
	[ 1327.572040] ohci1394: fw-host0: SelfID packet 0x833fc4dc received
	[ 1327.572042] ieee1394: Including SelfID 0xdcc43f83
	[ 1327.572043] ohci1394: fw-host0: SelfID complete
	[ 1327.572049] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1327.572053] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
	[ 1327.572167] ieee1394: NodeMgr: Processing reset for host 0
	[ 1327.572180] ohci1394: fw-host0: Single packet rcv'd
	[ 1327.572182] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1327.791291] ieee1394: send packet at S800: ffc30940 ffc1ffff f0000408
	[ 1327.791302] ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=2, tcode=0x4, speed=3
	[ 1327.791307] ohci1394: fw-host0: Starting transmit DMA ctx=0
	[ 1351.920795] raw1394:read_request called
	[ 1351.920795] ieee1394: send packet local: ffc11540 ffc1ffff f0000200
	[ 1351.920795] ieee1394: received packet: ffc11540 ffc1ffff f0000200
	[ 1351.920795] ieee1394: send packet local: ffc11560 ffc10000 00000000 06bb639d
	[ 1351.920795] ieee1394: received packet: ffc11560 ffc10000 00000000 06bb639d
	[ 1351.960815] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
	[ 1351.960823] ieee1394: send packet at S100: 01800000 fe7fffff
	[ 1351.960830] ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
	[ 1351.968798] raw1394:read_request called
	[ 1351.968798] ieee1394: send packet local: ffc11940 ffc1ffff f0001000
	[ 1351.968798] ieee1394: received packet: ffc11940 ffc1ffff f0001000
	[ 1351.968798] ieee1394: send packet local: ffc11960 ffc10000 00000000 44030600
	[ 1351.968798] ieee1394: received packet: ffc11960 ffc10000 00000000 44030600
	[ 1351.968798] raw1394:read_request called
	[ 1351.968798] ieee1394: send packet local: ffc11d40 ffc1ffff f0001004
	[ 1351.968798] ieee1394: received packet: ffc11d40 ffc1ffff f0001004
	[ 1351.968798] ieee1394: send packet local: ffc11d60 ffc10000 00000000 05000000
	[ 1351.968798] ieee1394: received packet: ffc11d60 ffc10000 00000000 05000000
	[ 1351.968798] raw1394:read_request called
	[ 1351.968798] ieee1394: send packet local: ffc12140 ffc1ffff f0001008
	[ 1351.968798] ieee1394: received packet: ffc12140 ffc1ffff f0001008
	[ 1351.968798] ieee1394: send packet local: ffc12160 ffc10000 00000000 04000400
	[ 1351.968798] ieee1394: received packet: ffc12160 ffc10000 00000000 04000400
	[ 1351.968798] raw1394:read_request called
	[ 1351.968798] ieee1394: send packet local: ffc12550 ffc1ffff f000100c 00100000
	[ 1351.968798] ieee1394: received packet: ffc12550 ffc1ffff f000100c 00100000
	[ 1351.968798] ieee1394: send packet local: ffc12570 ffc10000 00000000 00100000
	[ 1351.968798] ieee1394: received packet: ffc12570 ffc10000 00000000 00100000
	[ 1351.968917] raw1394:read_request called
	[ 1351.968925] ieee1394: send packet at S400: ffc03940 ffc1ffff f0000400
	[ 1351.968932] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
	[ 1360.293319] ohci1394: fw-host0: Get PHY Reg timeout [0x01008100/0x00000000/100]
	[ 1360.297320] ohci1394: fw-host0: Set PHY Reg timeout [0x010041c0/0x00004000/100]
	[ 1360.311369] raw1394:read_request called
	[ 1360.311378] ieee1394: send packet at S400: ffc03d40 ffc1ffff f0000400
	[ 1360.311386] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=15, tcode=0x4, speed=2
	[ 1375.405447] ohci1394: fw-host0: IntEvent: 00020010
	[ 1375.405453] ohci1394: fw-host0: irq_handler: Bus reset requested
	[ 1375.405456] ohci1394: fw-host0: Cancel request received
	[ 1375.405616] ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
	[ 1375.405626] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
	[ 1375.405641] ohci1394: fw-host0: IntEvent: 00010001
	[ 1375.405643] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00000011
	[ 1375.405648] ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
	[ 1375.405651] ohci1394: fw-host0: SelfID packet 0x803fc496 received
	[ 1375.405653] ieee1394: Including SelfID 0x96c43f80
	[ 1375.405655] ohci1394: fw-host0: SelfID packet 0x81408cd6 received
	[ 1375.405657] ieee1394: Including SelfID 0xd68c4081
	[ 1375.405658] ohci1394: fw-host0: SelfID for this node is 0x81408cd6
	[ 1375.405660] ohci1394: fw-host0: SelfID complete
	[ 1375.405665] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
	[ 1375.405669] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
	[ 1375.405672] ohci1394: fw-host0: Cycle master enabled
	[ 1375.405768] ieee1394: NodeMgr: Processing reset for host 0
	[ 1375.405784] ohci1394: fw-host0: Single packet rcv'd
	[ 1375.405786] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1375.405788] ohci1394: fw-host0: Single packet rcv'd
	[ 1375.405789] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
	[ 1375.417661] raw1394:read_request called
	[ 1375.417670] ieee1394: send packet at S400: ffc04140 ffc1ffff f0000400
	[ 1375.417678] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=16, tcode=0x4, speed=2
	[ 1375.417683] ohci1394: fw-host0: Starting transmit DMA ctx=0
	[ 1375.417697] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.417701] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.417705] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=16 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.424764] raw1394:read_request called
	[ 1375.424771] ieee1394: send packet at S400: ffc04540 ffc1ffff f0000400
	[ 1375.424778] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=17, tcode=0x4, speed=2
	[ 1375.424783] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.424798] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.424801] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.424805] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=17 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.434269] raw1394:read_request called
	[ 1375.434269] ieee1394: send packet at S400: ffc04940 ffc1ffff f0000400
	[ 1375.434269] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=18, tcode=0x4, speed=2
	[ 1375.434269] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.434269] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.434269] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.434269] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=18 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.438875] raw1394:read_request called
	[ 1375.438882] ieee1394: send packet at S400: ffc04d40 ffc1ffff f0000400
	[ 1375.438889] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=19, tcode=0x4, speed=2
	[ 1375.438893] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.438908] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.438911] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.438916] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=19 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.449898] raw1394:read_request called
	[ 1375.449904] ieee1394: send packet at S400: ffc05140 ffc1ffff f0000400
	[ 1375.449911] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=20, tcode=0x4, speed=2
	[ 1375.449916] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.449930] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.449933] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.449937] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=20 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.460924] raw1394:read_request called
	[ 1375.460931] ieee1394: send packet at S400: ffc05540 ffc1ffff f0000400
	[ 1375.460937] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=21, tcode=0x4, speed=2
	[ 1375.460942] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.460957] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.460960] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.460964] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=21 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.471952] raw1394:read_request called
	[ 1375.471959] ieee1394: send packet at S400: ffc05940 ffc1ffff f0000400
	[ 1375.471965] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=22, tcode=0x4, speed=2
	[ 1375.471970] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.471984] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.471988] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.471992] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=22 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.478971] raw1394:read_request called
	[ 1375.478977] ieee1394: send packet at S400: ffc05d40 ffc1ffff f0000400
	[ 1375.478984] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=23, tcode=0x4, speed=2
	[ 1375.478989] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.479003] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.479006] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.479010] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=23 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.489988] raw1394:read_request called
	[ 1375.489995] ieee1394: send packet at S400: ffc06140 ffc1ffff f0000400
	[ 1375.490002] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=24, tcode=0x4, speed=2
	[ 1375.490006] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.490021] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.490024] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.490028] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=24 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.497051] raw1394:read_request called
	[ 1375.497058] ieee1394: send packet at S400: ffc06540 ffc1ffff f0000400
	[ 1375.497065] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=25, tcode=0x4, speed=2
	[ 1375.497069] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.497084] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.497087] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.497091] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=25 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.504075] raw1394:read_request called
	[ 1375.504081] ieee1394: send packet at S400: ffc06940 ffc1ffff f0000400
	[ 1375.504088] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=26, tcode=0x4, speed=2
	[ 1375.504093] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.504107] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.504110] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.504114] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=26 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.515096] raw1394:read_request called
	[ 1375.515102] ieee1394: send packet at S400: ffc06d40 ffc1ffff f0000400
	[ 1375.515109] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=27, tcode=0x4, speed=2
	[ 1375.515114] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.515129] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.515132] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.515136] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=27 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.522107] raw1394:read_request called
	[ 1375.522113] ieee1394: send packet at S400: ffc07140 ffc1ffff f0000400
	[ 1375.522120] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=28, tcode=0x4, speed=2
	[ 1375.522125] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.522139] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.522142] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.522147] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=28 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.533129] raw1394:read_request called
	[ 1375.533136] ieee1394: send packet at S400: ffc07540 ffc1ffff f0000400
	[ 1375.533142] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=29, tcode=0x4, speed=2
	[ 1375.533147] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.533162] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.533165] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.533169] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=29 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.540188] raw1394:read_request called
	[ 1375.540196] ieee1394: send packet at S400: ffc07940 ffc1ffff f0000400
	[ 1375.540203] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=30, tcode=0x4, speed=2
	[ 1375.540208] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.540222] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.540225] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.540230] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=30 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.550277] raw1394:read_request called
	[ 1375.550277] ieee1394: send packet at S400: ffc07d40 ffc1ffff f0000400
	[ 1375.550277] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=31, tcode=0x4, speed=2
	[ 1375.550277] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.550277] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.550277] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.550277] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=31 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.554277] raw1394:read_request called
	[ 1375.554277] ieee1394: send packet at S400: ffc08140 ffc1ffff f0000400
	[ 1375.554277] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=32, tcode=0x4, speed=2
	[ 1375.554277] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.554277] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.554277] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.554277] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=32 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.565246] raw1394:read_request called
	[ 1375.565252] ieee1394: send packet at S400: ffc08540 ffc1ffff f0000400
	[ 1375.565259] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=33, tcode=0x4, speed=2
	[ 1375.565264] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.565278] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.565281] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008003
	[ 1375.565285] ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=33 ack=0x3 spd=0 data=0x00000000 ctx=0
	[ 1375.576621] raw1394:read_request called
	[ 1375.576629] ieee1394: send packet local: ffc12940 ffc1ffff f0000400
	[ 1375.576634] ieee1394: received packet: ffc12940 ffc1ffff f0000400
	[ 1375.576640] ieee1394: send packet local: ffc12960 ffc10000 00000000 89c90404
	[ 1375.576645] ieee1394: received packet: ffc12960 ffc10000 00000000 89c90404
	[ 1375.577637] raw1394:read_request called
	[ 1375.577647] ieee1394: send packet local: ffc12d40 ffc1ffff f0000404
	[ 1375.577652] ieee1394: received packet: ffc12d40 ffc1ffff f0000404
	[ 1375.577658] ieee1394: send packet local: ffc12d60 ffc10000 00000000 34393331
	[ 1375.577663] ieee1394: received packet: ffc12d60 ffc10000 00000000 34393331
	[ 1375.578684] raw1394:read_request called
	[ 1375.578693] ieee1394: send packet local: ffc13140 ffc1ffff f0000408
	[ 1375.578698] ieee1394: received packet: ffc13140 ffc1ffff f0000408
	[ 1375.578704] ieee1394: send packet local: ffc13160 ffc10000 00000000 32a264e0
	[ 1375.578709] ieee1394: received packet: ffc13160 ffc10000 00000000 32a264e0
	[ 1375.579658] raw1394:read_request called
	[ 1375.579668] ieee1394: send packet local: ffc13540 ffc1ffff f000040c
	[ 1375.579672] ieee1394: received packet: ffc13540 ffc1ffff f000040c
	[ 1375.579678] ieee1394: send packet local: ffc13560 ffc10000 00000000 05bd3000
	[ 1375.579683] ieee1394: received packet: ffc13560 ffc10000 00000000 05bd3000
	[ 1375.579702] raw1394:read_request called
	[ 1375.579705] ieee1394: send packet local: ffc13940 ffc1ffff f0000410
	[ 1375.579709] ieee1394: received packet: ffc13940 ffc1ffff f0000410
	[ 1375.579713] ieee1394: send packet local: ffc13960 ffc10000 00000000 13e30315
	[ 1375.579718] ieee1394: received packet: ffc13960 ffc10000 00000000 13e30315
	[ 1375.579734] raw1394:read_request called
	[ 1375.579737] ieee1394: send packet local: ffc13d40 ffc1ffff f0000414
	[ 1375.579741] ieee1394: received packet: ffc13d40 ffc1ffff f0000414
	[ 1375.579746] ieee1394: send packet local: ffc13d60 ffc10000 00000000 7d950400
	[ 1375.579750] ieee1394: received packet: ffc13d60 ffc10000 00000000 7d950400
	[ 1375.580062] raw1394:read_request called
	[ 1375.580066] ieee1394: send packet local: ffc14140 ffc1ffff f0000418
	[ 1375.580070] ieee1394: received packet: ffc14140 ffc1ffff f0000418
	[ 1375.580074] ieee1394: send packet local: ffc14160 ffc10000 00000000 bd300003
	[ 1375.580079] ieee1394: received packet: ffc14160 ffc10000 00000000 bd300003
	[ 1375.580096] raw1394:read_request called
	[ 1375.580099] ieee1394: send packet local: ffc14540 ffc1ffff f000041c
	[ 1375.580103] ieee1394: received packet: ffc14540 ffc1ffff f000041c
	[ 1375.580107] ieee1394: send packet local: ffc14560 ffc10000 00000000 03000081
	[ 1375.580112] ieee1394: received packet: ffc14560 ffc10000 00000000 03000081
	[ 1375.580128] raw1394:read_request called
	[ 1375.580131] ieee1394: send packet local: ffc14940 ffc1ffff f0000420
	[ 1375.580135] ieee1394: received packet: ffc14940 ffc1ffff f0000420
	[ 1375.580140] ieee1394: send packet local: ffc14960 ffc10000 00000000 c083000c
	[ 1375.580144] ieee1394: received packet: ffc14960 ffc10000 00000000 c083000c
	[ 1375.580160] raw1394:read_request called
	[ 1375.580163] ieee1394: send packet local: ffc14d40 ffc1ffff f0000424
	[ 1375.580167] ieee1394: received packet: ffc14d40 ffc1ffff f0000424
	[ 1375.580172] ieee1394: send packet local: ffc14d60 ffc10000 00000000 080000d1
	[ 1375.580176] ieee1394: received packet: ffc14d60 ffc10000 00000000 080000d1
	[ 1375.580193] raw1394:read_request called
	[ 1375.580196] ieee1394: send packet local: ffc15140 ffc1ffff f0000444
	[ 1375.580199] ieee1394: received packet: ffc15140 ffc1ffff f0000444
	[ 1375.580204] ieee1394: send packet local: ffc15160 ffc10000 00000000 1f8b0400
	[ 1375.580209] ieee1394: received packet: ffc15160 ffc10000 00000000 1f8b0400
	[ 1375.580225] raw1394:read_request called
	[ 1375.580228] ieee1394: send packet local: ffc15540 ffc1ffff f0000448
	[ 1375.580232] ieee1394: received packet: ffc15540 ffc1ffff f0000448
	[ 1375.580236] ieee1394: send packet local: ffc15560 ffc10000 00000000 5e000012
	[ 1375.580241] ieee1394: received packet: ffc15560 ffc10000 00000000 5e000012
	[ 1375.580257] raw1394:read_request called
	[ 1375.580260] ieee1394: send packet local: ffc15940 ffc1ffff f000044c
	[ 1375.580264] ieee1394: received packet: ffc15940 ffc1ffff f000044c
	[ 1375.580268] ieee1394: send packet local: ffc15960 ffc10000 00000000 03000081
	[ 1375.580273] ieee1394: received packet: ffc15960 ffc10000 00000000 03000081
	[ 1375.580412] raw1394:read_request called
	[ 1375.580415] ieee1394: send packet local: ffc15d40 ffc1ffff f0000450
	[ 1375.580419] ieee1394: received packet: ffc15d40 ffc1ffff f0000450
	[ 1375.580424] ieee1394: send packet local: ffc15d60 ffc10000 00000000 01000013
	[ 1375.580429] ieee1394: received packet: ffc15d60 ffc10000 00000000 01000013
	[ 1375.580568] raw1394:read_request called
	[ 1375.580572] ieee1394: send packet local: ffc16140 ffc1ffff f0000454
	[ 1375.580575] ieee1394: received packet: ffc16140 ffc1ffff f0000454
	[ 1375.580580] ieee1394: send packet local: ffc16160 ffc10000 00000000 05000081
	[ 1375.580585] ieee1394: received packet: ffc16160 ffc10000 00000000 05000081
	[ 1375.580793] raw1394:read_request called
	[ 1375.580797] ieee1394: send packet local: ffc16540 ffc1ffff f0000428
	[ 1375.580800] ieee1394: received packet: ffc16540 ffc1ffff f0000428
	[ 1375.580805] ieee1394: send packet local: ffc16560 ffc10000 00000000 2a2c0600
	[ 1375.580810] ieee1394: received packet: ffc16560 ffc10000 00000000 2a2c0600
	[ 1375.581010] raw1394:read_request called
	[ 1375.581013] ieee1394: send packet local: ffc16940 ffc1ffff f0000434
	[ 1375.581017] ieee1394: received packet: ffc16940 ffc1ffff f0000434
	[ 1375.581022] ieee1394: send packet local: ffc16960 ffc10000 00000000 756e694c
	[ 1375.581027] ieee1394: received packet: ffc16960 ffc10000 00000000 756e694c
	[ 1375.581225] raw1394:read_request called
	[ 1375.581228] ieee1394: send packet local: ffc16d40 ffc1ffff f0000438
	[ 1375.581232] ieee1394: received packet: ffc16d40 ffc1ffff f0000438
	[ 1375.581237] ieee1394: send packet local: ffc16d60 ffc10000 00000000 202d2078
	[ 1375.581242] ieee1394: received packet: ffc16d60 ffc10000 00000000 202d2078
	[ 1375.582722] raw1394:read_request called
	[ 1375.582727] ieee1394: send packet local: ffc17140 ffc1ffff f000043c
	[ 1375.582731] ieee1394: received packet: ffc17140 ffc1ffff f000043c
	[ 1375.582737] ieee1394: send packet local: ffc17160 ffc10000 00000000 6963686f
	[ 1375.582742] ieee1394: received packet: ffc17160 ffc10000 00000000 6963686f
	[ 1375.582760] raw1394:read_request called
	[ 1375.582763] ieee1394: send packet local: ffc17540 ffc1ffff f0000440
	[ 1375.582767] ieee1394: received packet: ffc17540 ffc1ffff f0000440
	[ 1375.582771] ieee1394: send packet local: ffc17560 ffc10000 00000000 34393331
	[ 1375.582776] ieee1394: received packet: ffc17560 ffc10000 00000000 34393331
	[ 1375.622293] ieee1394: send packet at S100: 01800000 fe7fffff
	[ 1375.622304] ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
	[ 1375.622310] ohci1394: fw-host0: Waking transmit DMA ctx=0
	[ 1375.622323] ohci1394: fw-host0: IntEvent: 00000001
	[ 1375.622327] ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
	[ 1375.622331] ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
	[ 1375.622363] ieee1394: send packet local: ffc17940 ffc1ffff f0000400
	[ 1375.622368] ieee1394: received packet: ffc17940 ffc1ffff f0000400
	[ 1375.622375] ieee1394: send packet local: ffc17960 ffc10000 00000000 89c90404
	[ 1375.622381] ieee1394: received packet: ffc17960 ffc10000 00000000 89c90404
	[ 1375.622400] ieee1394: send packet local: ffc17d40 ffc1ffff f0000404
	[ 1375.622404] ieee1394: received packet: ffc17d40 ffc1ffff f0000404
	[ 1375.622410] ieee1394: send packet local: ffc17d60 ffc10000 00000000 34393331
	[ 1375.622415] ieee1394: received packet: ffc17d60 ffc10000 00000000 34393331
	[ 1375.622433] ieee1394: send packet local: ffc18140 ffc1ffff f0000408
	[ 1375.622437] ieee1394: received packet: ffc18140 ffc1ffff f0000408
	[ 1375.622447] ieee1394: send packet local: ffc18160 ffc10000 00000000 32a264e0
	[ 1375.622452] ieee1394: received packet: ffc18160 ffc10000 00000000 32a264e0
	[ 1375.622467] ieee1394: send packet local: ffc18540 ffc1ffff f000040c
	[ 1375.622471] ieee1394: received packet: ffc18540 ffc1ffff f000040c
	[ 1375.622475] ieee1394: send packet local: ffc18560 ffc10000 00000000 05bd3000
	[ 1375.622480] ieee1394: received packet: ffc18560 ffc10000 00000000 05bd3000
	[ 1375.622495] ieee1394: send packet local: ffc18940 ffc1ffff f0000410
	[ 1375.622498] ieee1394: received packet: ffc18940 ffc1ffff f0000410
	[ 1375.622503] ieee1394: send packet local: ffc18960 ffc10000 00000000 13e30315
	[ 1375.622508] ieee1394: received packet: ffc18960 ffc10000 00000000 13e30315
	[ 1375.622528] ieee1394: send packet local: ffc18d50 ffc1ffff f0000400 04000000
	[ 1375.622532] ieee1394: received packet: ffc18d50 ffc1ffff f0000400 04000000
	[ 1375.622545] ieee1394: send packet local: ffc18d70 ffc10000 00000000 04000000
	[ 1375.622551] ieee1394: received packet: ffc18d70 ffc10000 00000000 04000000
	[ 1375.622573] ieee1394: Node changed: 0-00:1023 -> 0-01:1023
	[ 1375.709507] raw1394:read_request called
	[ 1375.709516] ieee1394: send packet local: ffc19140 ffc1ffff f0001000
	[ 1375.709522] ieee1394: received packet: ffc19140 ffc1ffff f0001000
	[ 1375.709528] ieee1394: send packet local: ffc19160 ffc10000 00000000 abd70400
	[ 1375.709534] ieee1394: received packet: ffc19160 ffc10000 00000000 abd70400
	[ 1375.710841] raw1394:read_request called
	[ 1375.710851] ieee1394: send packet local: ffc19540 ffc1ffff f0001004
	[ 1375.710856] ieee1394: received packet: ffc19540 ffc1ffff f0001004
	[ 1375.710863] ieee1394: send packet local: ffc19560 ffc10000 00000000 06000000
	[ 1375.710868] ieee1394: received packet: ffc19560 ffc10000 00000000 06000000
	[ 1375.711915] raw1394:read_request called
	[ 1375.711925] ieee1394: send packet local: ffc19940 ffc1ffff f0001008
	[ 1375.711929] ieee1394: received packet: ffc19940 ffc1ffff f0001008
	[ 1375.711936] ieee1394: send packet local: ffc19960 ffc10000 00000000 02000200
	[ 1375.711940] ieee1394: received packet: ffc19960 ffc10000 00000000 02000200
	[ 1375.713010] raw1394:read_request called
	[ 1375.713018] ieee1394: send packet local: ffc19d50 ffc1ffff f000100c 00080000
	[ 1375.713023] ieee1394: received packet: ffc19d50 ffc1ffff f000100c 00080000
	[ 1375.713031] ieee1394: send packet local: ffc19d70 ffc10000 00000000 00080000
	[ 1375.713036] ieee1394: received packet: ffc19d70 ffc10000 00000000 00080000
	[ 1375.714016] raw1394:read_request called
	[ 1375.714026] ieee1394: send packet local: ffc1a140 ffc1ffff f0000400
	[ 1375.714030] ieee1394: received packet: ffc1a140 ffc1ffff f0000400
	[ 1375.714037] ieee1394: send packet local: ffc1a160 ffc10000 00000000 89c90404
	[ 1375.714042] ieee1394: received packet: ffc1a160 ffc10000 00000000 89c90404
	[ 1375.715021] raw1394:read_request called
	[ 1375.715030] ieee1394: send packet local: ffc1a540 ffc1ffff f0000404
	[ 1375.715036] ieee1394: received packet: ffc1a540 ffc1ffff f0000404
	[ 1375.715041] ieee1394: send packet local: ffc1a560 ffc10000 00000000 34393331
	[ 1375.715046] ieee1394: received packet: ffc1a560 ffc10000 00000000 34393331
	[ 1375.715991] raw1394:read_request called
	[ 1375.716000] ieee1394: send packet local: ffc1a940 ffc1ffff f0000408
	[ 1375.716005] ieee1394: received packet: ffc1a940 ffc1ffff f0000408
	[ 1375.716011] ieee1394: send packet local: ffc1a960 ffc10000 00000000 32a264e0
	[ 1375.716016] ieee1394: received packet: ffc1a960 ffc10000 00000000 32a264e0
	[ 1375.717134] raw1394:read_request called
	[ 1375.717142] ieee1394: send packet local: ffc1ad40 ffc1ffff f000040c
	[ 1375.717147] ieee1394: received packet: ffc1ad40 ffc1ffff f000040c
	[ 1375.717153] ieee1394: send packet local: ffc1ad60 ffc10000 00000000 05bd3000
	[ 1375.717158] ieee1394: received packet: ffc1ad60 ffc10000 00000000 05bd3000
	[ 1375.717177] raw1394:read_request called
	[ 1375.717180] ieee1394: send packet local: ffc1b140 ffc1ffff f0000410
	[ 1375.717183] ieee1394: received packet: ffc1b140 ffc1ffff f0000410
	[ 1375.717188] ieee1394: send packet local: ffc1b160 ffc10000 00000000 13e30315
	[ 1375.717193] ieee1394: received packet: ffc1b160 ffc10000 00000000 13e30315
	[ 1375.717209] raw1394:read_request called
	[ 1375.717212] ieee1394: send packet local: ffc1b540 ffc1ffff f0000414
	[ 1375.717216] ieee1394: received packet: ffc1b540 ffc1ffff f0000414
	[ 1375.717220] ieee1394: send packet local: ffc1b560 ffc10000 00000000 7d950400
	[ 1375.717225] ieee1394: received packet: ffc1b560 ffc10000 00000000 7d950400
	[ 1375.717241] raw1394:read_request called
	[ 1375.717244] ieee1394: send packet local: ffc1b940 ffc1ffff f0000418
	[ 1375.717248] ieee1394: received packet: ffc1b940 ffc1ffff f0000418
	[ 1375.717253] ieee1394: send packet local: ffc1b960 ffc10000 00000000 bd300003
	[ 1375.717257] ieee1394: received packet: ffc1b960 ffc10000 00000000 bd300003
	[ 1375.717273] raw1394:read_request called
	[ 1375.717276] ieee1394: send packet local: ffc1bd40 ffc1ffff f000041c
	[ 1375.717280] ieee1394: received packet: ffc1bd40 ffc1ffff f000041c
	[ 1375.717285] ieee1394: send packet local: ffc1bd60 ffc10000 00000000 03000081
	[ 1375.717289] ieee1394: received packet: ffc1bd60 ffc10000 00000000 03000081
	[ 1375.717305] raw1394:read_request called
	[ 1375.717308] ieee1394: send packet local: ffc1c140 ffc1ffff f0000420
	[ 1375.717312] ieee1394: received packet: ffc1c140 ffc1ffff f0000420
	[ 1375.717316] ieee1394: send packet local: ffc1c160 ffc10000 00000000 c083000c
	[ 1375.717321] ieee1394: received packet: ffc1c160 ffc10000 00000000 c083000c
	[ 1375.717337] raw1394:read_request called
	[ 1375.717340] ieee1394: send packet local: ffc1c540 ffc1ffff f0000424
	[ 1375.717343] ieee1394: received packet: ffc1c540 ffc1ffff f0000424
	[ 1375.717348] ieee1394: send packet local: ffc1c560 ffc10000 00000000 080000d1
	[ 1375.717353] ieee1394: received packet: ffc1c560 ffc10000 00000000 080000d1
	[ 1375.717369] raw1394:read_request called
	[ 1375.717372] ieee1394: send packet local: ffc1c940 ffc1ffff f0000444
	[ 1375.717375] ieee1394: received packet: ffc1c940 ffc1ffff f0000444
	[ 1375.717380] ieee1394: send packet local: ffc1c960 ffc10000 00000000 1f8b0400
	[ 1375.717385] ieee1394: received packet: ffc1c960 ffc10000 00000000 1f8b0400
	[ 1375.717401] raw1394:read_request called
	[ 1375.717404] ieee1394: send packet local: ffc1cd40 ffc1ffff f0000448
	[ 1375.717407] ieee1394: received packet: ffc1cd40 ffc1ffff f0000448
	[ 1375.717412] ieee1394: send packet local: ffc1cd60 ffc10000 00000000 5e000012
	[ 1375.717416] ieee1394: received packet: ffc1cd60 ffc10000 00000000 5e000012
	[ 1375.717432] raw1394:read_request called
	[ 1375.717435] ieee1394: send packet local: ffc1d140 ffc1ffff f000044c
	[ 1375.717439] ieee1394: received packet: ffc1d140 ffc1ffff f000044c
	[ 1375.717443] ieee1394: send packet local: ffc1d160 ffc10000 00000000 03000081
	[ 1375.717448] ieee1394: received packet: ffc1d160 ffc10000 00000000 03000081
	[ 1375.717464] raw1394:read_request called
	[ 1375.717467] ieee1394: send packet local: ffc1d540 ffc1ffff f0000450
	[ 1375.717471] ieee1394: received packet: ffc1d540 ffc1ffff f0000450
	[ 1375.717475] ieee1394: send packet local: ffc1d560 ffc10000 00000000 01000013
	[ 1375.717480] ieee1394: received packet: ffc1d560 ffc10000 00000000 01000013
	[ 1375.717496] raw1394:read_request called
	[ 1375.717499] ieee1394: send packet local: ffc1d940 ffc1ffff f0000454
	[ 1375.717503] ieee1394: received packet: ffc1d940 ffc1ffff f0000454
	[ 1375.717507] ieee1394: send packet local: ffc1d960 ffc10000 00000000 05000081
	[ 1375.717512] ieee1394: received packet: ffc1d960 ffc10000 00000000 05000081
	[ 1375.717530] raw1394:read_request called
	[ 1375.717533] ieee1394: send packet local: ffc1dd40 ffc1ffff f0000428
	[ 1375.717537] ieee1394: received packet: ffc1dd40 ffc1ffff f0000428
	[ 1375.717541] ieee1394: send packet local: ffc1dd60 ffc10000 00000000 2a2c0600
	[ 1375.717546] ieee1394: received packet: ffc1dd60 ffc10000 00000000 2a2c0600
	[ 1375.717563] raw1394:read_request called
	[ 1375.717566] ieee1394: send packet local: ffc1e140 ffc1ffff f0000434
	[ 1375.717570] ieee1394: received packet: ffc1e140 ffc1ffff f0000434
	[ 1375.717574] ieee1394: send packet local: ffc1e160 ffc10000 00000000 756e694c
	[ 1375.717579] ieee1394: received packet: ffc1e160 ffc10000 00000000 756e694c
	[ 1375.717595] raw1394:read_request called
	[ 1375.717598] ieee1394: send packet local: ffc1e540 ffc1ffff f0000438
	[ 1375.717601] ieee1394: received packet: ffc1e540 ffc1ffff f0000438
	[ 1375.717606] ieee1394: send packet local: ffc1e560 ffc10000 00000000 202d2078
	[ 1375.717611] ieee1394: received packet: ffc1e560 ffc10000 00000000 202d2078
	[ 1375.717627] raw1394:read_request called
	[ 1375.717630] ieee1394: send packet local: ffc1e940 ffc1ffff f000043c
	[ 1375.717633] ieee1394: received packet: ffc1e940 ffc1ffff f000043c
	[ 1375.717638] ieee1394: send packet local: ffc1e960 ffc10000 00000000 6963686f
	[ 1375.717643] ieee1394: received packet: ffc1e960 ffc10000 00000000 6963686f
	[ 1375.717658] raw1394:read_request called
	[ 1375.717661] ieee1394: send packet local: ffc1ed40 ffc1ffff f0000440
	[ 1375.717665] ieee1394: received packet: ffc1ed40 ffc1ffff f0000440
	[ 1375.717670] ieee1394: send packet local: ffc1ed60 ffc10000 00000000 34393331
	[ 1375.717674] ieee1394: received packet: ffc1ed60 ffc10000 00000000 34393331
	[ 1375.810459] raw1394:read_request called
	[ 1375.810467] ieee1394: send packet local: ffc1f140 ffc1ffff f0001000
	[ 1375.810472] ieee1394: received packet: ffc1f140 ffc1ffff f0001000
	[ 1375.810479] ieee1394: send packet local: ffc1f160 ffc10000 00000000 abd70400
	[ 1375.810484] ieee1394: received packet: ffc1f160 ffc10000 00000000 abd70400
	...



