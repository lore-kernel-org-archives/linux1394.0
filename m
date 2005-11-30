From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051130215456.GE2891@localhost>
References: <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost> <20051130195020.GB2891@localhost> <438E1468.3090506@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <438E1468.3090506@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 13:56:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 30, 2005 at 10:06:48PM +0100, Stefan Richter wrote:
> Wolfgang Pfeiffer wrote:
> >
> >--------------------------------------------------
> >
> >Not being sure on those different port results: Perhaps I simply
> >plugged the Firewire cable to a different connector at the SCSI board
> >(I have 2 of those connectors at this board).
> 
> Port numbers are fixed, unlike the physical ID and unlike who is parent 
> and who is child. IOW which port is connected and which is not depends 
> on where you plug something in, while the physical ID of a node and the 
> roles of connected neighbour nodes is somewhat random. (If IRM is 
> enabled, Linux tries to become the topmost parent = root node = the one 
> with the highest physical ID with a software-issued bus reset.)
> 
> >But in the end I don't know whether the "unknown" output above is
> >related to the SCSI disk here at all ...
> 
> Is there a 3rd device except the Powerbook and the Disk?

A 3rd device attached connected to the one Firewire connector? No.

> 
> So far I assumed you had a hub, e.g. an Apple Cinema Display.

I don't even know exactly what the latter is. The machine is a
Titanium IV, about 2 years old. The other devices connected to the
machine are plugged to the USB connectors, and the router to the
Ethernet connector:

I've connected to one of the USB connectors a cable for my digicam
(that in turn is not always connected to this USB cable). The 2nd USB
connector at the computer is connected to a USB Hub. I connect my
mouse, for instance, to the latter ...

Here's a quick picture from the backside of this machine:
http://wolfgangpfeiffer.com/titanium.back.jpg

At the very left yo see the power cable, next is Firewire, Ethernet,
Camera USB cable, then the cable to the USB Hub - in that order
... (Why do I like cameras ... :)

> However 
> there are also devices which have a built-in hub. These show up as two 
> nodes while one would expect to see only one node. Such devices consist 
> internally of a PHY chip (the one with external connectors, with one 
> more port than externally visible), another PHY, and a link layer 
> controller; the latter two possibly being integrated in a single chip. I 
> don't know if the SYM13FW501 is only a LLC or an integrated LLC & PHY. 
> The TSB41LV03A is a 3-port PHY.

Yes. But I didn't understand much ... :) 

> 
> However it doesn't matter much if the device has one or two PHYs.

Good ... :)

Until then

Regards
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



