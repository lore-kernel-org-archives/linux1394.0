Message-ID: <4BF99AFA.7030503@s5r6.in-berlin.de>
Date: Sun, 23 May 2010 23:15:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] ffado + juju + several audio interfaces
References: <201005232248.56830.arnold@arnoldarts.de>
In-Reply-To: <201005232248.56830.arnold@arnoldarts.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnold Krille <arnold@arnoldarts.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Arnold Krille wrote:
> I don't remember where the "current" discussions take place.

(Cross posts between a moderated and unmoderated list are not quite ideal.)

...
> With several devices connected, it seems to only find the last device on the 
> bus. That is PC->firepod->saffire, it only sees the saffire. And it crashes rather 
> soon because something is not working right. With the old stack, ffado would 
> see both devices and run them as one.
> This seems to me like a kernel or libraw1394 bug.

It's high time for me to get a >1 audio devices test setup myself.

I found that at least ffado-test misbehaves if run as normal user with
the standard permissions policy, i.e. access to all but AV/C (and IIDC)
nodes denied.

Example:

$ ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.0.0-1836
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
   0       0x00d04b21010212c8  0x0000D04B  0x0000F970   LaCie SA - LaCie
Firewire speakers
36997870276: Error (configrom.cpp)[ 148] initialize: Could not parse
config rom of node 1 on port 0
=== 1394 PORT 1 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
36998155445: Error (configrom.cpp)[ 148] initialize: Could not parse
config rom of node 0 on port 1
no message buffer overruns


# ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.0.0-1836
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
   0       0x00d04b21010212c8  0x0000D04B  0x0000F970   LaCie SA - LaCie
Firewire speakers
   1       0x001e8c0001ad7abc  0x00001E8C  0x00000000   Linux Firewire -
=== 1394 PORT 1 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
   0       0x080028560000319b  0x00080028  0x00000000   Linux Firewire -
   1       0x000aac07006a74e7  0x00000AAC  0x00000007   TerraTec
Electronic GmbH  - PHASE X24 FW
=== 1394 PORT 2 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
37123254817: Error (configrom.cpp)[ 148] initialize: Could not parse
config rom of node 0 on port 2
=== 1394 PORT 3 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
37123601549: Error (configrom.cpp)[ 148] initialize: Could not parse
config rom of node 0 on port 3
no message buffer overruns


This is with nodes with inactive link or no link at bus 2 and 3 (hubs,
powered-down storage devices).

Do jackd's firewire driver and ffado-test share device discovery code?

What if you grant yourselves access permission to all /dev/fw*, i.e.
including the local node?
-- 
Stefan Richter
-=====-==-=- -=-= =-===
http://arcgraph.de/sr/



