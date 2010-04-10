Message-ID: <4BC06706.8060504@s5r6.in-berlin.de>
Date: Sat, 10 Apr 2010 13:54:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <20100214230427.1d549380@ninja>	<4B81178D.1020501@s5r6.in-berlin.de>	<20100227130317.0ac1fb37@ninja>
	<20100321192252.49837035@ninja>
In-Reply-To: <20100321192252.49837035@ninja>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Matthias B." <msbREMOVE-THIS@winterdrache.de>
Cc: linux1394-devel@lists.sourceforge.net

Matthias B. wrote on 2010-03-21:
> On Sat, 27 Feb 2010 13:03:17 +0100
> "Matthias B." <msbREMOVE-THIS@winterdrache.de> wrote:
> 
>> I have built a minimal kernel a few days ago with only the bare
>> essentials to allow me to work and so far I've not had another lockup.
>> But they were not frequent enough to allow me to draw any conclusions,
>> yet. I'll have to observe at least for 1 or 2 weeks to be sure.
> 
> 
> Okay, after several weeks without incident I compiled 1394 into my
> kernel again today, and after just 1 hour of work my system locked up
> hard again. All I did was check "Firewire driver stack" and "OHCI-1394
> controllers" in menuconfig.

I believe that the MMIO register contents that the driver is getting
from the chip are bogus.  Either there is something wrong with the
board, or the 1394 controller is simply defective.

Maybe we could add code to the driver which attempts to disable the chip
ASAP when a "register access failure" interrupt comes in.  But it must
be something that can be done in hardware IRQ handler context...
-- 
Stefan Richter
-=====-==-=- -=-- -=-=-
http://arcgraph.de/sr/



