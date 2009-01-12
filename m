Message-ID: <496B7D19.7040102@s5r6.in-berlin.de>
Date: Mon, 12 Jan 2009 18:25:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire bug
References: <BAY117-W43AADD9A87374ABBFCBDF8F2D80@phx.gbl>
In-Reply-To: <BAY117-W43AADD9A87374ABBFCBDF8F2D80@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: M K <ota_yhteytta@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

M K wrote:
> 
> BUG:
> when connecting canon md110 to firewire port hangs computer completely.
> each time caps lock starts to flash.

Please send bug reports to the development mailinglist, not just to me.
It is not necessary to subscribe to the list for this purpose.
(List Cc'd, full quote follows for the list.)

> 
> Infomation
> ==========
> 
> lspci:
> ...
> 08:00.0 FireWire (IEEE 1394): JMicron Technologies, Inc. IEEE 1394 Host Controller
> 08:00.1 System peripheral: JMicron Technologies, Inc. SD/MMC Host Controller
> 08:00.2 SD Host controller: JMicron Technologies, Inc. Standard SD Host Controller
> 08:00.3 System peripheral: JMicron Technologies, Inc. MS Host Controller
> 08:00.4 System peripheral: JMicron Technologies, Inc. xD Host Controller
> ...

JMicron controllers are somewhat problematic.  We already have a
workaround for another problem with them in the drivers.

The culprit could also be the camera though.

> 
> fedora 10: kernel 2.6.27.5-117.fc10.i686 dmesg:
> 
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_ohci: inconsistent self IDs
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
> firewire_core: skipped bus generations, destroying all nodes
> firewire_core: Parent port inconsistency for node 0: parent_count=1
> firewire_core: topology build failed

What happens is that the controller sends many interrupts to the CPU,
signaling to the CPU that the driver can now read "self identification"
data from a buffer.  Yet the controller stored garbage in this buffer.

Does the machine lock up due to that?  I suppose not, otherwise you
wouldn't have obtained this log... unless you used netconsole perhaps.

I expect these kinds of events to cause high CPU load, possibly to a
degree that makes the machine almost (but not entirely) unusable.  It
should however go back to normal when you unplug the cable.  Does it?

> 
> zenwalk kernel 2.6.27.10?:
> ochi1394: fw-host0: SelfID is inconsistent [0x00000000,0x00000000]
> ochi1394: fw-host0: SelfID is inconsistent [0x00000000,0x00000000]
> some hexadesimal numbers in brackets 0x0000732, 0x4900ebbe, 0x000014F7, 0x000014F8, 0x000081a4,
>                                      0x12f895db, 0x000007f6

Does this lock up?

> 
> chakra-i686-081220-alpha1.iso:
> iee1394: SelfIDs failed root check
> iee1394: Error in SelfID stage, resetting
>                   .
>                   .
>                   .
> ... and machine hangs

Which exact kernel version does this distro have?

> 
> jaunty-desktop-i386.iso (kernel:2.6.28):
> starting machine with canon md110 connected in firewire port end in hang after few seconds.
> Caps lock flashes.

Uh oh, that's bad.  Is this distro attaching ieee1394 + ohci1394 to the
controller (I think it does) or firewire-core + firewire-ohci?
-- 
Stefan Richter
-=====-==--= ---= -==--
http://arcgraph.de/sr/



