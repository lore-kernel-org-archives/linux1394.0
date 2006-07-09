Date: Sat, 08 Jul 2006 21:29:17 -0400
From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: on patch "update pmac32_defconfig"
In-reply-to: <44B041F7.6000302@s5r6.in-berlin.de>
Message-id: <1152408557.11731.512.camel@grayson>
MIME-version: 1.0
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<1152392236.11731.481.camel@grayson>
	<44B026D8.8060904@s5r6.in-berlin.de>
	<1152395876.11731.494.camel@grayson>
	<44B041F7.6000302@s5r6.in-berlin.de>
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

On Sun, 2006-07-09 at 01:38 +0200, Stefan Richter wrote:
>  	if (!(host->config_roms & HPSB_CONFIG_ROM_ENTRY_IP1394))
> +#ifdef CONFIG_IEEE1394_CONFIG_ROM_IP1394
>  		return;
> +#else
> +		... add IP1394 ROM entry ...
> +#endif

Ideally, it would always add the entry when eth1394 is loaded, and never
be in ieee1394 as default for the host. Which is the right way to do
things.

Thing about it. The host is not ip1394 capable until eth1394 is loaded.
So let's say we load ohci1394/ieee1394, and a remote node advertises
that it is ip1394 capable, then eth1394 would get loaded (by udev, just
the way it is now), and eth1394 would register our local host as ip1394
capable, which should send a signal to the remote (bus reset, rescan of
bus) that it has an ip1394 capable peer as well.

I think that's the way to go. Would solve things all the way around.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




