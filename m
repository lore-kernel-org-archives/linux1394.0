Message-Id: <200403102309.i2AN9Je5013278@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: SB Audigy mp3 OK under 2.6
In-Reply-To: <404F9B4B.7090803@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 15:29:24 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

On 10 Mar, Mark Knecht wrote:
> Ben,
>     I don't know if it actually works, but at least the problem where 
> the SB is generating interrupts and throwing messages all the time seems 
> to be gone under 2.6.3.
[...]
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 

Does it use that interrupt perhaps exclusively now or is it still
a shared interrupt?
-- 
Stefan Richter
-=====-=-=-- --== -=-==
http://arcgraph.de/sr/




