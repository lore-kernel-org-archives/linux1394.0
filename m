From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem -- FIXED
Message-ID: <NDBBLGIKBJENLAMOLFHGOEONDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <200310282235.43160.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 15:33:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

>
> An optimisation to get round the power on laptops problem might
> be to only
> enable all ports if the BIOS didn't enable any ports itself.
>

On laptops there may be a 3-port Phy internally where only one port is used.
(I.e. - they may have used a chip with more ports than physical connectors.)
Turning on all ports would not make sense in that case. It would just burn
power for no purpose.

Maybe something like gscanbus where the user could gain some control? If you
saw a port on a node that was not hooked up, then you could power it down
yourself? (Using a script or something?)

Not very user friendly....

I somehow expect that Matt Pujol will pop up about now, whack me down a bit,
and then give us a answer that actually makes sense! ;-)

- Mark





