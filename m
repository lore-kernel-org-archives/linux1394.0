Message-ID: <41C0D875.3070704@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: architectural excursus (Re: A solution for bus resets)
References: <20041213.082657.112626482.ppercot@free.fr> <41C04B80.2090203@s5r6.in-berlin.de>
In-Reply-To: <41C04B80.2090203@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 15 16:36:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick Percot <ppercot@free.fr>

I wrote:
> in terms of the IEEE 1394 architecture

I thought I should elaborate what those terms mean, or at least what I 
believe they meant. An IEEE 1394 node is laid out like this:

+--------------------------------------------------+
| application software, including protocol drivers |
+--------------------------------------------------+
   iso interface   async interface    mgmt interface
         |                |                  |
         |        +---------------+   +-------------+
         |        |  transaction  |---| bus manage- |
         |        |     layer     |   | ment layer: |
         |        +---------------+   | bus manager,|
         |                |           | isochronous |
+--------------------------------+   | resource    |
|           link layer           |---| manager,    |
+--------------------------------+   | cycle       |
                 |                    | master,     |
+--------------------------------+   | node        |
|          physical layer        |---| controller  |
+--------------------------------+   +-------------+
                 |
            FireWire bus

OHCI chips and presumably PCILynx chips implement the link layer, node 
controller(?), and cycle master. The phy may be separate hardware or be 
integrated into an OHCI chip. The rest is software. The IEEE 1394 spec 
details the functionality of phy, link, transaction layer, bus 
management, the interfaces between them, and their interfaces to 
application software, including application-level drivers (drivers for 
protocols that are defined outside of IEEE 1394, like SBP-2).

Linux' 1394 stack looks about like this:

  interfaces to kernel-space apps and user-space apps
        |        |        |        |        |
+--------------------------------------------------+
| high level: "protocol drivers" like eth1394,     |
| sbp2, video1394, ... and raw1394 as generic      |-- inter-
| interface to userspace                           |   faces
+--------------------------------------------------+   to
                          |                             the
+--------------------------------------------------+   Linux
| mid level: the ieee1394 driver; includes appli-  |   driver
| cation and management level functionality (node  |-- model
| manager, config ROM parsing functions) and basic |
| functionality (the transaction layer)            |
+--------------------------------------------------+
                          |
+--------------------------------------------------+
| low level: ohci1394 and pcilynx                  |
| provide glue to link layer and node controller   |
+--------------------------------------------------+

One goal of the developers of this stack was to keep the high level 
separated from the low level, mostly in order to allow for easier 
development of additional low level drivers.

The transaction layer serves for asyncronous read, write, and lock 
transfers. The idea of this layer is to keep applications above the 
transaction layer free from considerations of transactions, their 
subactions, retries and so on. Although I boldly drew the transaction 
layer in the ieee1394 mid level, I am not so sure whether transaction 
layer functionality is also found in the other levels (especially low 
level and perhaps even in the controller hardware) and whether Linux' 
1394 transaction layer and the transaction layer specified by IEEE 1394 
are fully comparable in the first place.

The nodemgr contains general application-level code (keep track of nodes 
connected to the bus, probe their config ROMs, bind high-level drivers 
to them) and some functionality of the isochronous resource manager. 
(The two low-level drivers and the link layer controller hardware 
contain IRM functionality, too.) The IRM provides a central point on the 
1394 bus for administration of channels and bandwidth for isochronous 
transfers. An IRM may also take on some of the tasks of a bus manager if 
there is no BM present on the bus. Such tasks are partially implemented 
by the nodemgr. Bus manager functionality is not implemented in Linux.

The config ROM parsing functions provided by the ieee1394 driver are 
basically a library which is used by the nodemgr and by protocol 
drivers. "Configuration ROM" is information about properties of a node 
which is presented by this node to all other nodes for read-only access. 
It is a tree-like data structure whose layout follows IEEE 1212 = 
ISO/IEC 13213. This spec is also referenced by application specs like 
SBP-2 and, I guess, the AV/C family of specs.

Since IEEE 1212 is not at all limited to IEEE 1394, this code could be 
potentially moved out of the ieee1394 driver in order to be used by 
other device drivers. Speaking of moving code up and down: Some of the 
high level drivers, in particular those which deal with iso 
applications, are considered obsolete and may be deleted at some point 
in the future --- maybe soon --- because the raw1394 driver, libraw1394 
and additional application specific libraries may take the place of 
those protocol drivers. BTW, even some of the bus management 
functionality could perhaps be implemented outside of the kernel.

Please CMIIW.
-- 
Stefan Richter
-=====-=-=-- ==-- =----
http://arcgraph.de/sr/



