From: Christian Iversen <chrivers@iversen-net.dk>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently on 2.6.8.1
References: <Pine.LNX.4.44.0409050434540.8779-100000@sasami.anime.net> <1098631356.10824.33.camel@mulgrave> <200410241222.50426.dtor_core@ameritech.net>
In-Reply-To: <200410241222.50426.dtor_core@ameritech.net>
MIME-Version: 1.0
Message-Id: <200410241930.47104.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 24 10:31:01 2004
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sunday 24 October 2004 19:22, Dmitry Torokhov wrote:
> On Sunday 24 October 2004 10:22 am, James Bottomley wrote:
> > The trace doesn't show any error handler activity at all.  Are there no
> > messages in the log about offlining the device?  If not, it sounds like
> > there's a problem somewhere in the firewire system.
>
> The thing is that the hang is happening only with CD/DVD devices (sr_mod)
> and not with hard drives (sd_mod) and as far as I can tell SBP2 does not
> differentiate betweeh an HD and a CD so I think there is something going
> on in sr_mod code.

I can't see the start of the thread, but I have a very similar problem with 
external CD-ROMs in usb-2.0 cases. Whenever I unplug them, they kill the 
entire system (usb subsystem at first, then the whole kernel locks up). Since 
both usb and 1394 uses the scsi-subsystem, maybe there is a connection? 

I'm going to investigate further, and send information to the linux usb devel 
list, but I thought I'd mention it here. If it's the same problem, it's 
definately a grave problem with the scsi code. This is tested on 3 different 
controllers, 2 different motherboards and 3 different kernels. 2.6.7-2.6.9 
all have this problem. 2.6.5-rc3 works like a charm, and I haven't tested 
2.6.6. 

-- 
Regards,
Christian Iversen



