Subject: Re: Isochronous audio streaming broken with ieee1394 revision 1220
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040603114051.0e596a98.hvilleneuve@cvds.com>
References: <20040603114051.0e596a98.hvilleneuve@cvds.com>
Message-Id: <1086312624.2609.18.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  3 18:32:18 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2004-06-03 at 08:40, Hugo Villeneuve wrote:
> Hi,
> 
> 	The isochronous audio streaming is broken with revision 1220 of ieee1394. If I use version 1220, but with only files "hosts.h" and "hosts.c" from revision 1219, everything works fine.

I don't have any audio streaming hardware to test this so could you
provide some more details?  Were there any error messages from the
kernel?  Does the equipment you're connecting to require certain
information in the ConfigROM of the computer you're using that is not
there?

The code in rev. 1220 of hosts.[ch] changes the delay mechanism used to
generate the ConfigROM and issue a bus reset accordingly.  Rev. 1219,
used a timer and the code ran in interrupt context.  Rev. 1220 uses a
work queue which runs in a task.

To cover a couple basic assumptions, you're using a 2.6 kernel with the
trunk 1394 code, right?

> 
> 	Hugo.
-- 
Steve Kinneberg




