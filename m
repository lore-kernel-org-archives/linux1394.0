From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 200GB WD drive only 137GB usable
Message-ID: <NDBBLGIKBJENLAMOLFHGMEFBBLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <568030000.1047626561@[10.0.1.8]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 14 07:07:40 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Martin,
   The information supplied by David and Humphrey is basically correct.
There's the response I got from my contact overnight at Oxford.

"There is a reason.. the 911 hardware doesn't understand ATA6. However, by
various devious means we have managed to work around this limitation,
unfortunately a hardware mod is needed on the PCB to work with large drives
other than Maxtor.

Firmware version 3.7 supports all drives, and will auto-detect whether it
can
use the sectors beyond the 28-bit boundary. If it can't, it just limits the
reported disk size in the READ CAPACITY data (if I remember correctly..)

The safest course of action in the host is to believe what the RBC commands
tell
you, then if you can get the latest firmware onto an enclosure with a
hardware
mod it will report the full size."

   From this response, it appears that hardware development type people can
probably get it to work, but whether you can update the firmware on _your_
system is dependent on your capabilities and the tools you have available to
do such things.

   I am not clear whether his last paragraph is an option for our Linux sbp2
driver or not.

   Additionally, the info I sent yesterday about the ADS Pyro Drive Kit that
supports 1394 and USB 2.0 does have an Oxford chipset that understand ATA-6,
although I have not tested that kit with a large drive.

Good luck,
Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of David
> Caldwell
> Sent: Thursday, March 13, 2003 11:23 PM
> To: Linux1394-Devel
> Subject: Re: 200GB WD drive only 137GB usable
>
>
> On 03/13/03 16:19:50 -0800 Humphrey Liu wrote:
>
> > Oxford911 only has a patch to support large drive from Maxtor,
> not drives
> > from other vendors.  Even with Maxtor HD, you will need to upgrade your
> > firmware.  Contact Oxford if you want to give a try.
>
> This was true at one point, but Oxford has released new firmware with a
> hardware hack to get around the limitation in the 911 state
> machine. These
> boards can support 48 bit LBA, but you have to give up dual LUN
> support. I
> don't know if the software upgrade will work without the hardware change,
> so it may not be possible to upgrade an existing bridge board to
> support 48
> bit (unless you are good at soldering surface mount parts :-)).
>
> Someone wrote:
> >> Martin,
> >>    I do not think the Oxford 911 version does support this. They state
> >> they are ATA-5 compliant.
> >>
> >>    However, the Oxford 922 states that it is ATA-6 compliant
> and has LBA
> >> support for large drives. This 922 chip contains both 1394 and USB 2.0
> >> support.
>
> The 922 does not have the state machine problem and works with 48 bits
> natively. Also, the 922 is 1394b compliant.
>
> -David
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open!
> Get cracking and register here for some mind boggling fun and
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





