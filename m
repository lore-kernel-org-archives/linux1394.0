Date: Sat, 28 Apr 2007 12:57:54 +0200 (MEST)
From: Jan Engelhardt <jengelh@localhost>
Subject: Re: [PATCH 13/30] Use menuconfig objects - IEEE1394
In-Reply-To: <463324CD.1010604@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.61.0704281254280.506@yvahk01.tjqt.qr>
References: <Pine.LNX.4.61.0704102046520.32056@yvahk01.tjqt.qr>
	<Pine.LNX.4.61.0704102316160.32056@yvahk01.tjqt.qr>
	<4632638D.2050004@s5r6.in-berlin.de>
	<Pine.LNX.4.61.0704280944100.506@yvahk01.tjqt.qr>
	<463324CD.1010604@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>


On Apr 28 2007 12:41, Stefan Richter wrote:
>
>So, shall I put Jan's patch aside until there is only one stack left?

Sort of.

>Or what about:
>
>	menuconfig FIREWIRE_SUPPORT
>		tristate "IEEE 1394 (FireWire) support"
>
>	config FIREWIRE
>		tristate "new FireWire stack, alias Juju"
>		depends on FIREWIRE_SUPPORT && !(IEEE1394=y)
>		default m
>	[...]
>
>	config IEEE1394
>		tristate "legacy FireWire stack"
>		depends on FIREWIRE_SUPPORT && !(FIREWIRE=y)

Would
&& FIREWIRE != y
work?

>		default m
>	[...]
>
>	comment "You can have both stacks installed but should blacklist
>	         the modules of one of them.  Else modules from both
>	         stacks will be autoloaded on hotplug events."
>		depends on FIREWIRE && IEEE1394

If you *really* want to do that, then have it. But when a menu has
two or three choices (in this case: larger subsystems), it's rand()
for me whether or not to convert to menuconfig.
Feel free.



Jan
-- 



