From: Martin Mueller <mm@sig21.net>
Message-ID: <20040602091457.GB3144@judas>
References: <1086162592.2365.5.camel@defiant>
Mime-Version: 1.0
In-Reply-To: <1086162592.2365.5.camel@defiant>
Subject: Re: Datatransfer with SBP2 dieing
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  2 02:15:02 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, Jun 02, 2004 at 09:49:52AM +0200, Matthias Bläsing wrote:
> 
>   1- 25: USB2/Firewire Combo PCMCIA Card is inserted
> 26- 35: Device is plugged in the first time
> 36- 49: Device is unplugged and connected again
> 50    : Mount of Device
> 51-201: While trying to copy an mp3 file (finally cp dies)
> 
> I also attached the output of gscanbus after the second plugin.
> 
> It's an Oxford 911 combinend with an Cypress USB2 Chipset for the USB2
> part. But neight works correctly. (Actually I have to say under linux,
> unter Windows XP the reading works as expected)
> 
> I tried a CD-ROM and a DVD-Burner in the case an both didn't work as
> expected.
> 
> If you need more information I would be glad to assist. But please tell
> me how. I really want to make the burner work.

I see the same problems. However as a workaround you may try the
following options:

I have two sbp2 disks, that require "serialize_io=1" as parameter to
the sbp2 module and one sbp2 disk that requires "max_speed=1" as
module. That way I end up with

modprobe sbp2 serialize_io=1 max_speed=1 

when I use all three disks concurrently. My forth disk is an very old
Oxford 911 device, which doesn't need any params.

This does have some impact on performace. The disk requiring the
max_speed=1 argument crashes under heavy transfers with max_speed=2
and needs to be powercycled to be recogniezed again. All three devices
work flawlessly under WindowsXP or MacOS.

bye
  MM
--
Normaliser Unix c'est comme pasteuriser le camembert, L.R.



