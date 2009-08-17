Message-ID: <4A89B241.7000004@s5r6.in-berlin.de>
Date: Mon, 17 Aug 2009 21:40:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
	<9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
	<4A896409.3090803@s5r6.in-berlin.de>
	<F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
In-Reply-To: <F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> Well, I guess that from my perspective, the way things currently work is 
> a little odd.
> 
> I think that it is strange that the device file for a device on the bus 
> changes if the bus topology changes. I understand that the idea is that 
> the /dev/fw files are appended with the node number, but that is not 
> really consistent with the higher-level software view of the bus (IMHO).

Not really.  The %d in /dev/fw%d is an arbitrary number, handed out by 
firewire-core to a core-internal node representation when a node was 
discovered ( = its config ROM successfully read).  firewire-core picks 
the number which is the lowest unused number at this moment.

When the bus topology changes, node representations which stay there 
(because firewire-core re-discovered the node) keep their %d number, and 
udev does not remove their device file.

Among else this means...

> It seems to me that a better representation would be to have /dev files 
> for the local nodes of each Host Bus Adapters (that don't go away unless 
> the HBA goes away -- e.g. something like a cardbus card or an 
> ExpressCard that has been ejected),

...that the local node's device file does not go away before the entire 
bus goes away.

The local node's device file may be inaccessible to libraw1394 though, 
due to file access policy.

> and then some sort of consistent dev 
> file for each enumerated node (maybe something like /dev/fw<guid> and 
> /dev/fw<guid>.<unit>),

Udev helpers can implement any device file naming policy imaginable (or 
any symlink naming policy).  However, enhanced names by themselves won't 
help libraw1394 anyway because libraw1394 is too low-level.  Libraw1394 
doesn't actually support the notion of a node, it only talks to a bus.

So, maybe we /could/ help libraw1394 a little bit with new device files 
which represent a bus (not a local node or any node).  But which kinds 
of operations would be supported by such files?  How would a typical 
Linux distribution implement an access policy for these files?  (I'd 
like to stay away from this if possible.)
-- 
Stefan Richter
-=====-==--= =--- =---=
http://arcgraph.de/sr/



