From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem -- FIXED
References: <NDBBLGIKBJENLAMOLFHGGEOLDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGEOLDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310282235.43160.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 14:40:05 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tuesday 28 October 2003 22:23, Mark Knecht wrote:
> > Found the problem. The Disabled bit (bit 0 (i386) of the Port
> > Status Page of
> > the PHY) for each port on the PHY is set to 1. I added a hack in
> > to set it to
> > 0, and now it can see the ipod fine.
> >
> > Proper patch in an hourish. Sounds like the BIOS on most machines
> > enables the
> > ports, but doesn't on mine for some reason.
>
> Now that's pretty exciting. I wonder why it's set incorrectly?
>
> Actually....is your iPod self powered or cable powered when you are using
> it?

Its cable powered only.

> I don't think it applies here, but there is a 'problem' called the 'Dead
> Phy' problem.
> [snip]
> It's possible that the Realtek device is more sensitive to this sort of
> condition than most. You could test it (possibly) if you had power
> delivered to your iPod through a power supply instead of the cable, if
> that's possible.

It didn't detect the remote PC (which is self powered :) when I plugged the 
two together, so I don't think its a powering issue.

An optimisation to get round the power on laptops problem might be to only 
enable all ports if the BIOS didn't enable any ports itself.




