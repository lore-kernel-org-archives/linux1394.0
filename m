Subject: Re: disable one 1394 adapter?
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <404DE1D3.9050201@controlnet.com>
References: <404DE1D3.9050201@controlnet.com>
Message-Id: <1078934564.1767.5.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 08:21:09 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-03-09 at 07:25, Mark Knecht wrote:
> Hi,
>     In a system with two 1394 adapters, how can I tell the driver stack 
> to just ignore a specific one of them?
> 
> Thanks,
> Mark
> 

Is there no one to respond to this question? 

This machine is using 5-7% CPU time dealing with bad interrupts coming
from a Sound Blaster 1394 port that is supposedly OHCI but the Linux
stack doesn't handle correctly. I'd really like to find a way to tell
the 1394 stack jsut to not use the card.

I'm on a 2.4.25 kernel.

Thanks,
Mark




