Message-ID: <447E9A22.10307@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: kernel 2.6.16 insta-hang when unloading ohci1394
References: <447C0E0F.7090506@joow.be> <447DC6C1.70005@s5r6.in-berlin.de>
In-Reply-To: <447DC6C1.70005@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  1 00:41:59 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote:
>> I just experienced several instant hangs, nothing helps (not even 
>> magic sysreq).
>> The hang occurs when I:
>> * try to remove a cardbus ohci adapter
>> * or when I do modprobe -r ohci1394
>>
>> kernels exhibiting this behaviour:
>> 2.6.16-1.2122_FC5  (Fedora Core 5 updates)
>> 2.6.16-1.2080.13.rdt.rhfc5.ccrma (PlanetCCRMA)
>>
>> Nothing is written to the system log.
>>
>> Distro is Fedora Core 5
>> hardware is a Pentium M notebook
> ...
>> 02:09.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A 
>> IEEE-1394a-2000 Controller (PHY/Link)
> ...
>> 02:0b.0 CardBus bridge: O2 Micro, Inc. OZ711M1/MC1 4-in-1 
>> MemoryCardBus Controller (rev 20)
> ...
>> 03:00.0 FireWire (IEEE 1394): NEC Corporation uPD72874 IEEE1394 OHCI 
>> 1.1 3-port PHY-Link Ctrlr (rev 01)
> 
> Were there other 1394 drivers loaded besides ohci1394+ieee1394 before or 
> while it hangs?
> 
> Did you ever use this hardware with older kernels?
yes, I used it with 2.6.14 on fedora4 for a long time, and the problems 
didn't occur. Now I have reinstalled the machine with fedora5, 
initiating the problem.

However I did use your git backports to compile the most recent ieee1394 
drivers when I used fc4, and I can't recall any problems with ejecting. 
I did experience hangs from time to time, but I blaimed the RT patches 
for that. Which I'm not running now btw.

> 
> Sometimes it is possible to get some last messages by switching to a 
> virtual text console and run
> # killall klogd
> # klogd
> there. This will restart klogd in background but with output to this 
> console. Then unload ohci1394 from this console or eject the card.

I'll try that. Along with a debug build of the modules to see what happens.

Pieter



