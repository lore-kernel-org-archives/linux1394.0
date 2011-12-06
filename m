Message-ID: <4EDE3750.7030009@yahoo.fr>
Date: Tue, 06 Dec 2011 13:40:00 -0200
From: Vianney <vidac2000@yahoo.fr>
MIME-Version: 1.0
Subject: Re: 28079.198652] firewire_ohci : Register Access failure - please
	notify linux1394-devel@lists.sf.net
References: <4E9C8025.6090509@yahoo.fr> <20111205145743.58ac0b78@stein>
	<4EDD1354.5080104@yahoo.fr> <20111205230409.5a011609@stein>
In-Reply-To: <20111205230409.5a011609@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

Le 05/12/2011 20:04, Stefan Richter a écrit :
> Recently, there have been several reports about closely related 
> problems with this combined 1394 + SDHC controller coming in, e.g.: 
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719 (neither 
> IEEE 1394 devices nor SD cards detected; this is mostly fixed with 
> latest kernels), or 
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688 (IEEE 1394 
> devices not detected after a suspend--resume cycle). Your problem --- 
> restore after hibernation gets stuck sometimes even if you actually 
> have not even an IEEE 1394 device attached, right? --- is more severe 
> but has quite likely the same underlying cause as bug 881688 
> (controller not properly initialized during restore). 

Ok, thanks, I'll take a look at that.

>> I'm using ubuntu and I am currently in 11.10 but it already happened
>> with 11.4 (others I don't know).
> I am not an Ubuntu user myself, but guessing from random web search
> reports, you can prevent firewire-ohci from being loaded during boot-up by
> adding it to /etc/modprobe.d/blacklist.conf.
>
> If this alone is insufficient, you may possibly have to update the initrd
> image (initial RAM disk, from which several kernel drivers are already
> loaded before the final filesystem is present).  If so, here are two
> links; by maybe you find better Ubuntu related documentation about it or
> somebody else can comment how it's best done:
> https://bugs.launchpad.net/ubuntu/+source/kino/+bug/6290/comments/78
> http://marc.info/?l=linux1394-user&m=130289059932203
>
> If you want to keep using the driver but want to have it removed from
> the kernel each time before the laptop is suspended, then I believe you
> have to add something like
> SUSPEND_MODULES="firewire-ohci"
> to /etc/pm/config.d/unload_module or /etc/pm/config.d/00sleep_module.
>
>> What is this driver ?
> It enables the FireWire/ IEEE 1394/ iLink connector (and the OHCI-1394
> link layer controller behind it, in case of your laptop the O2 Micro chip).
> If you attach any IEEE 1394 device (cameras, audio, video, storage
> device, other 1394 equipped PCs, or whatever), additional protocol
> drivers or 1394-specific application programs channel their traffic with
> those devices trough firewire-ohci.

Thank you very much (all of you here) for your dedication.

-- 
Vianney

