Message-Id: <200211262209.gAQM9REL017320@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: DMA, logfiles and gray hair...
In-Reply-To: <200211251158.MAA11035@gamma.dou.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 14:10:05 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: lars@manox.dk
Cc: linux1394-devel@lists.sourceforge.net

On 25 Nov, Lars Dalgaard wrote:
> I've searched desperately for some application code examples but have only 
> been able to find the Coriander source. Unfortunately there seems to be a 
> mismatch some where. In my "dc1394_control.h" the prototype for 
> dc1394_dma_setup(...) is:
[...]
> Please not the different parametercount.

Double-check the versions of the various sources you have.

> producing about 500kb of data every second - none of which seems to be 
> error-data. [...] I'm sure this is not normal operational mode - how can 
> the logging be turned off?

By a switch in the kernel config, 1394 section.

(I can't help with the rest, I'm not a video user.)
-- 
Stefan Richter
-=====-=--=- =-== ==-=-
http://arcgraph.de/sr/




