Message-ID: <448495EB.9090308@s5r6.in-berlin.de>
Date: Mon, 05 Jun 2006 22:36:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel 2.6.16 insta-hang when unloading ohci1394
References: <447C0E0F.7090506@joow.be> <447DC6C1.70005@s5r6.in-berlin.de>
	<447E9A22.10307@joow.be>
In-Reply-To: <447E9A22.10307@joow.be>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
>>> I just experienced several instant hangs, nothing helps (not even 
>>> magic sysreq).
>>> The hang occurs when I:
>>> * try to remove a cardbus ohci adapter
>>> * or when I do modprobe -r ohci1394
>>>
>>> kernels exhibiting this behaviour:
>>> 2.6.16-1.2122_FC5  (Fedora Core 5 updates)
>>> 2.6.16-1.2080.13.rdt.rhfc5.ccrma (PlanetCCRMA)
>>>
>>> Nothing is written to the system log.
...

Although it seems unlikely to me, the hl_irqs_lock patch from today 
might help. It is also in my updates for 2.6.14 ... 2.6.17-rc5(-mm), 
patchset v82.
-- 
Stefan Richter
-=====-=-==- -==- --=-=
http://arcgraph.de/sr/



