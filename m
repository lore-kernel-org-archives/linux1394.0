Subject: Re: How to dump AV/C commands??
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
Message-Id: <1059789346.11569.7.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  1 18:57:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kohei Ogura <koh39@sfc.wide.ad.jp>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-08-01 at 14:19, Kohei Ogura wrote:
> Hi,
> I'm new to this mailing list.
> 
> I have a probrem dumping AV/C commands with linux, sended from Windows 
> application.
> 
> I'm using an Analog DV-converter which can recieve analog TV stream and 
> convert it to DV stream. This device has an Windows application which 
> can control the channel of the tuner and other stuffs. I'm trying to 
> dump the command send by Windows with Linux by making fcp_handler and 
> wait the command with loop_iterate. But the iterate doesn't even 
> response.

That would be because your Linux box is not getting the FCP request
packets from the Windows box.  FCP registers are accessed in
point-to-point manner and OHCI chips will ignore all request packets not
address to the node that it is part of.  What you is need is something
like a FireWire snooper which will capture all packets sent across the
FireWire bus (kind of like an ethernet card in promiscuous mode).

The PCILynx chip is capable of being placed in a mode where it can
capture all FireWire packets, but the Linux driver for that chip does
not support that feature.





