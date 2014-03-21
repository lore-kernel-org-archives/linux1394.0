Message-ID: <532BEC4D.7040702@sakamocchi.jp>
Date: Fri, 21 Mar 2014 16:37:49 +0900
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

(Mar 18 2014 22:37), Stefan Richter wrote:
>> The root node is node 0; the order in the output of lsfirewirephy would change.
>
> Actually the root node is the one with the highest physical ID.
> (And somewhat related, the IRM is the node with highest physical ID out
> of those nodes which are IRM contenders.)

I find this situation just after loading firmware. It's not between bus 
reset. See this log:

Powering-on:
[17015.145123] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 155
[17015.145129] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 155
[17015.145297] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 156, 
local node ID ffc1
[17015.145302] firewire_ohci 0000:0c:06.0: selfID 0: 807f8762, phy 0 
[-p.] S400 gc=63 -3..-10W Li
[17015.145306] firewire_ohci 0000:0c:06.0: selfID 0: 817f8c5c, phy 1 
[--c] S400 gc=63 -3W Lc
[17015.212793] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 157
[17015.212950] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 157, 
local node ID ffc0
[17015.212956] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c58, phy 0 
[--p] S400 gc=63 -3W Lc
[17015.212960] firewire_ohci 0000:0c:06.0: selfID 0: 817f8772, phy 1 
[-c.] S400 gc=63 -3..-10W Li
[17015.646072] firewire_core 0000:0c:06.0: rediscovered device fw0
...
[17015.676228] firewire_core 0000:0c:06.0: created device fw1: GUID 
000d6c04107feef8, S400
[17015.676235] firewire_core 0000:0c:06.0: phy config: new root=ffc0, 
gap_count=5
[17015.676278] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00c50000 
ff3affff
[17015.676311] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 158
[17015.676329] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 158, 
local node ID ffc1
[17015.676333] firewire_ohci 0000:0c:06.0: selfID 0: 80458760, phy 0 
[-p.] S400 gc=5 -3..-10W L
[17015.676337] firewire_ohci 0000:0c:06.0: selfID 0: 81458c5e, phy 1 
[--c] S400 gc=5 -3W Lci
[17056.866039] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8208 
ffe37df7
[17056.866050] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8300 
ffe37cff
[17056.866054] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8428 
ffe37bd7
[17056.866058] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8542 
ffe37abd
[17056.866061] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8642 
ffe379bd
[17056.866064] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8796 
ffe37869
[17056.866068] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148200 
ffeb7dff
[17056.866071] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148300 
ffeb7cff
[17056.866074] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148400 
ffeb7bff
[17056.866077] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148500 
ffeb7aff
[17056.866081] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148600 
ffeb79ff
[17056.866084] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148700 
ffeb78ff
[17056.866257] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8208 
fee37df7
[17056.866264] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8300 
fee37cff
[17056.866268] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8428 
fee37bd7
[17056.866271] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8543 
fee37abc
[17056.866274] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8645 
fee379ba
[17056.866278] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8702 
fee378fd
[17056.866281] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148200 
feeb7dff
[17056.866285] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148300 
feeb7cff
[17056.866288] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148400 
feeb7bff
[17056.866291] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148500 
feeb7aff
[17056.866294] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148600 
feeb79ff
[17056.866297] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148700 
feeb78ff

$ sudo ./lsfirewirephy
bus 0, node 0: 080028:424296  Texas Instruments TSB41AB1/2
bus 0, node 1: 080028:434502  Texas Instruments TSB43AB23
$ ./firewire-request /dev/fw1 read 0xfffff000021c
error: cancelled

Loading firmware:
$ ./firewire-request /dev/fw1 write 0xFFFFC8021000 010000000000110100000000

[17071.019933] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 159
[17071.019948] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 159, 
local node ID ffc1
[17071.019953] firewire_ohci 0000:0c:06.0: selfID 0: 807f8862, phy 0 
[-p.] S400 gc=63 +0W Lci
[17071.019957] firewire_ohci 0000:0c:06.0: selfID 0: 817f8c5c, phy 1 
[--c] S400 gc=63 -3W Lc
[17071.019971] firewire_core 0000:0c:06.0: phy config: new root=ffc1, 
gap_count=5
[17071.020001] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01c50000 
fe3affff
[17071.020035] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 160
[17071.020045] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 160, 
local node ID ffc1
[17071.020048] firewire_ohci 0000:0c:06.0: selfID 0: 80458860, phy 0 
[-p.] S400 gc=5 +0W Lc
[17071.020052] firewire_ohci 0000:0c:06.0: selfID 0: 81458c5e, phy 1 
[--c] S400 gc=5 -3W Lci
[17071.145752] firewire_ohci 0000:0c:06.0: AR spd 0 tl 0a, ffc0 -> ffc1, 
ack_pending , QW req, fffff0000004 = 00000400
[17071.145786] firewire_ohci 0000:0c:06.0: AT spd 0 tl 0a, ffc1 -> ffc0, 
ack_complete, W resp
[17071.146137] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 00bf0000 
ff40ffff
[17071.146819] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 161
[17071.146875] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 161, 
local node ID ffc0
[17071.146880] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c58, phy 0 
[--p] S400 gc=63 -3W Lc
[17071.146884] firewire_ohci 0000:0c:06.0: selfID 0: 81458872, phy 1 
[-c.] S400 gc=5 +0W Lci
[17071.396712] firewire_ohci 0000:0c:06.0: AT spd 0 tl 16, ffc0 -> ffc1, 
ack_pending , Lk req, fffff000021c 8,2
[17071.396909] firewire_ohci 0000:0c:06.0: AR spd 2 tl 16, ffc1 -> ffc0, 
ack_complete, Lk resp 4,2
...
[17116.647095] firewire_core 0000:0c:06.0: refreshed device fw1
[17116.647148] firewire_ohci 0000:0c:06.0: AT spd 0 tl 32, ffc0 -> ffc1, 
ack_pending , Lk req, fffff000021c 8,2
[17116.647412] firewire_ohci 0000:0c:06.0: AR spd 2 tl 32, ffc1 -> ffc0, 
ack_complete, Lk resp 4,2
[17126.639255] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8208 
ffe37df7
[17126.639266] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8300 
ffe37cff
[17126.639269] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8428 
ffe37bd7
[17126.639273] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148200 
ffeb7dff
[17126.639277] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148300 
ffeb7cff
[17126.639280] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148400 
ffeb7bff
[17126.639283] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148500 
ffeb7aff
[17126.639286] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148600 
ffeb79ff
[17126.639298] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8543 
ffe37abc
[17126.639307] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8645 
ffe379ba
[17126.639312] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 00148700 
ffeb78ff
[17126.639345] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 001c8702 
ffe378fd
[17126.639509] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8208 
fee37df7
[17126.639516] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8300 
fee37cff
[17126.639526] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8428 
fee37bd7
[17126.639541] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8542 
fee37abd
[17126.639545] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148200 
feeb7dff
[17126.639557] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148300 
feeb7cff
[17126.639564] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148400 
feeb7bff
[17126.639573] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148500 
feeb7aff
[17126.639581] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148600 
feeb79ff
[17126.639585] firewire_ohci 0000:0c:06.0: AT ack_complete, PHY 01148700 
feeb78ff
[17126.639601] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8642 
fee379bd
[17126.639607] firewire_ohci 0000:0c:06.0: AR ack_complete, PHY 011c8796 
fee37869

$ sudo ./lsfirewirephy
bus 0, node 0: 080028:434502  Texas Instruments TSB43AB23
bus 0, node 1: 080028:424296  Texas Instruments TSB41AB1/2
$ ./firewire-request /dev/fw1 read 0xfffff000021c
result: 00000001

Scheduling bus reset:
$ ./firewire-request /dev/fw1 reset

[17154.104722] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 162
[17154.104737] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 162, 
local node ID ffc0
[17154.104742] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c5a, phy 0 
[--p] S400 gc=63 -3W Lci
[17154.104746] firewire_ohci 0000:0c:06.0: selfID 0: 817f8870, phy 1 
[-c.] S400 gc=63 +0W Lc

$ sudo ./lsfirewirephy
bus 0, node 0: 080028:434502  Texas Instruments TSB43AB23
bus 0, node 1: 080028:424296  Texas Instruments TSB41AB1/2
$ ./firewire-request /dev/fw1 read 0xfffff000021c
result: 00000001


Regards

Takashi Sakamoto
o-takashi@sakamocchi.jp




