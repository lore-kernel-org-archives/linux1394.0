From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
MIME-Version: 1.0
References: <1691317584.20041116194933@php-site.de>
Subject: Re: complete crash with SMP
Message-ID: <29632.1100883266@www70.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 19 08:55:06 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

Today I tried a P4 3,06 Ghz HT with a SMP-Kernel with exactely the same
result. The complete machine freezes when I don't disable the device.
So, I tried to handle this freeze with another process that just 
reacts on the ARM-calls. The machine freezes after I startet the second
program. I assume just when the ARM-handler is registered. That means there
is probably a bigger problem with SMP as I though.

best regards
Matthias

> Hi,
> 
> today I tried to tweak a little bit. I uncommented parts of the
> Raw1394.c and/or Ohci1394.c. The only thing that was pretty
> successful was to disable the complete DMA-transfer in the ohci
> driver. After this everything worked except the ARM-transfer.
> FCP-commands worked fine and when I crashed my user space application
> nothing serious happened.
> So I tried to disable the raw_write notification in raw1394.c and
> after this. I crashed the user space-application and my PC hang up.
> Isn't that weird that the crash of the user space application may
> cause these problems.
> (Crash of the user space application means only that no arm_unregister
> was called and the device is still sending data to the PC.)
> Conclusion the bug has to be inside the ohci1394.c. I still think it's
> a locking behaviour.
>  
> best regards
> Matthias
> 



