From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <NDBBLGIKBJENLAMOLFHGKEKIDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGKEKIDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310281433.24145.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 06:37:27 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>

> I think that your iPod will get more attention. It will likely get worked
> out.

I'd like to determine whether this is an ipod or an nforce2 ieee1394 issue. 

As I don't have any other ieee1394 devices, can I just plug two ieee1394 PCs 
together using a standard firewire cable?

> > Hi, dunno if this is any help. Its definitely using the current nforce2
> > workaround in the code; I turned on full debugging and got the  "Detected
> > bus-reset loop. Forced a bus reset!" message. So as you say, sounds like
> > there is another issue.
> >
> > Incidentally, theres no sign of an nforce2-specific firewire driver; any
> > workaround has to be in MS's standard ieee1394 drivers.
>
> Or there is no work around required at all. It's possibly just a
> long-standing oversight in the Linux driver that's never been worked out.

I now have the ieee1394a spec and the OHCI1394 specs, so I can hopefully help 
out identifying anything like this. 




