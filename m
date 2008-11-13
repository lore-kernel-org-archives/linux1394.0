Message-ID: <491C6C1C.8040102@s5r6.in-berlin.de>
Date: Thu, 13 Nov 2008 19:04:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Socket Like APIs for 1394
References: <ae699bf70811130321l71dd834cs9101c5176eda8000@mail.gmail.com>
	<20081113154123.8736.qmail@stuge.se>
	<491C6A77.7080603@s5r6.in-berlin.de>
In-Reply-To: <491C6A77.7080603@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> In Linux, this can be implemented in userspace on top of libraw1394. The
> library provides an obvious API to send requests, and a not quite as
> obvious API to respond to incoming requests to registered CSR address
> ranges.
> 
> FCP is a little bit special as it uses fixed known CSR locations which
> are shared between multiple drivers (userspace drivers and possibly
> kernelspace drivers) on the same host.
> 
> IP over 1394 and SBP-2 use address ranges which can be dynamically
> allocated and which are then announced to the bus by means of unit
> directory entries in the configuration ROM and (in case of SBP-2) by
> further protocol traffic between the respective nodes.

PS:
Libraw1394 also has an API for adding contents to the config ROM.
Actually the API lets one replace the whole ROM, which was deprecated in
the raw1394 driver a while ago but never improved in libraw1394, and is
not supported by the new firewire drivers a.k.a. Juju anymore.

One example of a program which uses libraw1394 to expose a unit
directory in the configuration ROM and to serve incoming requests to CSR
address ranges is the userspace SBP-2 target driver "Endpoint",
http://ieee1394.wiki.kernel.org/index.php/Utilities#Endpoint
-- 
Stefan Richter
-=====-==--- =-== -==-=
http://arcgraph.de/sr/



