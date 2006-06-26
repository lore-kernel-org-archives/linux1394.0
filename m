Date: Mon, 26 Jun 2006 16:08:55 +0200
From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: [linux-audio-dev] ieee1394 deadlock on RT kernels
In-reply-to: <449F96B2.1000807@joow.be>
Message-id: <1151330936.2872.129.camel@grayson>
MIME-version: 1.0
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>
	<449F96B2.1000807@joow.be>
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

On Mon, 2006-06-26 at 10:11 +0200, Pieter Palmers wrote:
> Lee Revell wrote:
> 
> >On Mon, 2006-06-26 at 01:08 +0200, Pieter Palmers wrote:
> >  
> >
> >>Hi,
> >>
> >>We are experiencing 'soft' deadlocks when running our code (Freebob, 
> >>i.e. userspace lib for firewire audio) on RT kernels. After a few 
> >>seconds, I get a kernel panic message that signals a soft lockup.
> >>    
> >>
> >
> >Can we see the kernel panic message? ;-)
> >
> >  
> >
> no :p. I'm sorry for being a jerk, but I'm not going to type over that 
> message just so that you can confirm that it indeed is a 'soft lockup' 
> (or whatever it is called exactly) and that it occurs in the 
> ohci1394_iso_unregister_tasklet. You'll have to take my word on it. If 
> you need some specific part of the kernel message, you can get it. Tell 
> me what you wqant and why, that way I can learn something from it.

Take damn a digital photo. I'm sorry for being a jerk, but I'm not going
to debug an oops blind :P

Seriously, if you are going to ask for help, be prepared to provide the
info requested, or plan on getting little to no help.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




