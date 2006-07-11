From: Dan Dennedy <dan@dennedy.org>
Subject: Re: on patch "update pmac32_defconfig"
Date: Mon, 10 Jul 2006 18:44:09 -0700
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<44B041F7.6000302@s5r6.in-berlin.de>
	<1152408557.11731.512.camel@grayson>
In-Reply-To: <1152408557.11731.512.camel@grayson>
MIME-Version: 1.0
Message-Id: <200607101844.09629.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@ubuntu.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Anton Blanchard <anton@samba.org>

On Saturday 08 July 2006 6:29 pm, Ben Collins wrote:
> On Sun, 2006-07-09 at 01:38 +0200, Stefan Richter wrote:
> >  	if (!(host->config_roms & HPSB_CONFIG_ROM_ENTRY_IP1394))
> > +#ifdef CONFIG_IEEE1394_CONFIG_ROM_IP1394
> >  		return;
> > +#else
> > +		... add IP1394 ROM entry ...
> > +#endif
>
> Ideally, it would always add the entry when eth1394 is loaded, and never
> be in ieee1394 as default for the host. Which is the right way to do
> things.
>
> Thing about it. The host is not ip1394 capable until eth1394 is loaded.
> So let's say we load ohci1394/ieee1394, and a remote node advertises
> that it is ip1394 capable, then eth1394 would get loaded (by udev, just
> the way it is now), and eth1394 would register our local host as ip1394
> capable, which should send a signal to the remote (bus reset, rescan of
> bus) that it has an ip1394 capable peer as well.
>
> I think that's the way to go. Would solve things all the way around.

Except when connecting to another Linux box configured the same way, right? 
Because neither the local or remote Linux hosts indicate RFC 2734 compliant 
until eth1394 is loaded and neither have eth1394 loaded by default. There 
should be some way for someone defining a network interface to cause eth1394 
to be loaded regardless of what is on the bus.



