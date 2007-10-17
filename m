Message-ID: <47164E63.2030301@s5r6.in-berlin.de>
Date: Wed, 17 Oct 2007 20:03:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Agere Card and Repeaters (point grey)
References: <3837A13D3DF08A4DB16A6B40F5607679895F60@spacemail.space.nrl.navy.mil>
In-Reply-To: <3837A13D3DF08A4DB16A6B40F5607679895F60@spacemail.space.nrl.navy.mil>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Billy Wagner (Contractor)" <billy.wagner@nrl.navy.mil>
Cc: linux1394-devel@lists.sourceforge.net

Billy Wagner wrote:
>  This is digging up an old thread, but I have the same problem posted
> here: 
> 
> http://marc.info/?l=linux1394-devel&m=117760544114990&w=2

According to that, the unkillable hang is in raw1394_read.  An
unkillable hang means a deadlock in kernel code, if I'm not mistaken.

>  I have a system with Agere chipsets, and when I try to put a repeater
> in the system, my system hangs on calls to dc1394_find_cameras (and its
> v1 equivalents)...
> 
>  To help diagnose, we attached a packet sniffer on the line. It appears
> that, as the computer checks the 1394 nodes for "Cameraicity", when it
> hits the repeaters, they time out (The repeaters are FireNEX cat5
> repeaters). Strangely, under Windows there is no problem, only under
> Linux
> 
>  While switching cards (and chipsets) probably will solve the problem,
> my employers would probably like more of an explanation as to the source
> of the problem. Does anyone have an idea on why this problem may be
> occurring?

What about "cat /proc/$PID/wchan" with the PID of your program when it
hangs?  Also, what kernel do you use?

What makes me wonder is that I never had problems with gscanbus which
uses raw1394_read too.  Neither with the repeater in an Apple display,
nor with a slightly buggy repeater which has the link-active bit set in
its selfID packet but of course doesn't have a link layer and
transaction layer, nor with an old CD-RW which has an additional
repeater PHY built in, nor with certain HDD enclosures which, when
switched off, keep their PHY enabled as repeater if bus power is
available.  (Gscanbus and firecontrol/1394commander are the only
userspace FireWire programs I use myself; I am not a libraw1394 user
otherwise, nor of libdc1394.)

Of course the FireWire transactions, when sent to a node without link
and transaction layer, will time out --- AFAIR with "missing ACK".
But this should better not send the raw1394 driver into deadlock.
-- 
Stefan Richter
-=====-=-=== =-=- =---=
http://arcgraph.de/sr/



