From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem -- FIXED
References: <NDBBLGIKBJENLAMOLFHGOEONDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGOEONDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310290332.29450.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 19:33:16 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tuesday 28 October 2003 23:29, Mark Knecht wrote:
> > An optimisation to get round the power on laptops problem might
> > be to only
> > enable all ports if the BIOS didn't enable any ports itself.
>
> On laptops there may be a 3-port Phy internally where only one port is
> used. (I.e. - they may have used a chip with more ports than physical
> connectors.) Turning on all ports would not make sense in that case. It
> would just burn power for no purpose.
>
> Maybe something like gscanbus where the user could gain some control? If
> you saw a port on a node that was not hooked up, then you could power it
> down yourself? (Using a script or something?)
>
> Not very user friendly....

Hrrm, I wonder what Windows does. Its obviously not relying on the ports in 
the PHY device being in any particular state to begin with.

I don't recall there being any ieee1394 initialisation stuff in the ACPI DSDT 
on my machine (or any of the many DSDTs I have looked at).. and theres 
nowhere else to put such information really.

There isn't any funky port detection routine mentioned in the IEEE 1394-1995 
spec is there?  (I don't have this)

Another method to do it would be to have a kernel thread monitoring the bias 
bits in the PHY. Even though the ports were disabled on mine, the bias bits 
were still set properly when I plugged/unplugged devices.... you could 
monitor this and only properly turn the port on as appropriate. 




