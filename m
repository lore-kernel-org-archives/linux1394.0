From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem -- FIXED
Message-ID: <NDBBLGIKBJENLAMOLFHGGEOLDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <200310282131.20210.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 14:27:10 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

>
> Found the problem. The Disabled bit (bit 0 (i386) of the Port
> Status Page of
> the PHY) for each port on the PHY is set to 1. I added a hack in
> to set it to
> 0, and now it can see the ipod fine.
>
> Proper patch in an hourish. Sounds like the BIOS on most machines
> enables the
> ports, but doesn't on mine for some reason.
>
>

Now that's pretty exciting. I wonder why it's set incorrectly?

Actually....is your iPod self powered or cable powered when you are using
it?

I don't think it applies here, but there is a 'problem' called the 'Dead
Phy' problem.

http://www.semiconductors.philips.com/news/content/file_443.html

The problem goes something like this:

1) You have another 1394 device attached to your port (your iPod, for
instance) but it is not powered up

2) You do NOT generate cable power. (This might be a jumper setting on your
motherboard.)

3) You do generate TPBIAS which causes the unpowered device to power up 'a
little bit'.

4) The TPBIAS voltage leaks through the other device and generates enough
voltage that it appears to operate, but  incorrectly.

5) The whole bus doesn't work right and you have a problem.

It's possible that the Realtek device is more sensitive to this sort of
condition than most. You could test it (possibly) if you had power delivered
to your iPod through a power supply instead of the cable, if that's
possible.

Great that you found a solution. Turning on all ports will burn a bit more
power on laptop type machines that have more than 1 port (not many do) but
it's better that it works.

Cheers,
Mark





