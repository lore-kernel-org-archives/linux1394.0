From: wwp <subscript@free.fr>
Subject: Re: Status of Oxford 922
Message-ID: <20050321235400.7cd68103@tethys.mollux.org>
In-Reply-To: <423F4795.2030803@s5r6.in-berlin.de>
References: <20040126184812.D5A5C228029@www.dstorage.com>
	<20050321145244.7ff8b92c@tethys.montpellier.4js.com>
	<423F4795.2030803@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 21 14:54:21 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello Stefan,


On Mon, 21 Mar 2005 23:15:49 +0100 Stefan Richter <stefanr@s5r6.in-berlin.de>
wrote:

> wwp wrote:
> > On Mon, 26 Jan 2004 12:47:48 -0600 "Brenton D. Rothchild"
> > <brothchild@dstorage.com> wrote:
> >>I've noticed a few posts in the archives that people are working on
> >>true 1394b support.  
> >>
> >>What would be the status of compatibility with the Oxford 922?  I've got
> >an >external 500GB RAID bay that is begging to get hooked up :)
> > 
> > I'm about to buy such hardware (500GB RAID thru an Oxford 922), did you
> > get any reply or experience w/ this hardware?
> 
>  From what I have read on the lists, S800 hardware works just fine under 
> Linux, including the OXFW922.
> 
> RAID is however a different matter: Certain products which have RAID0 
> implemented in the bridge's firmware do not work for some people. In 
> particular, LaCie BigDisks have been sometimes reported to be affected 
> by mysterious scsi errors which cause extremely slow performance or 
> unrecoverable transfer failures. However, the BigDisks work for other 
> people without a glitch under Linux. --- And on the other hand, there 
> are the long-standing sbp2 problems under Linux 2.6. I have the 
> impression that people who try soft RAID are more likely to see these 
> problems than those who use only simple disks without RAID.
> 
> BTW, Linux is not yet fully compliant to IEEE 1394b, but the one known 
> remaining problem does not affect S800 devices: 
> http://marc.theaimsgroup.com/?t=107781458700006

Thanks a lot for your reply!

For the archives: I've finally found that the device I'm about to buy - a
derived of Stardom SOHOTANK U7-1-WB - is working fine under Linux thru the USB
interface, as I could see here:

User feedback:
http://www.qbik.ch/usb/devices/showdev.php?id=2479

The device itself:
http://www.stardom.com.tw/web/pro-sr3500.htm

Some resellers in France (product name differs):
http://www.macway.com/product_info.php?products_id=2819
http://www.energy-micro.com/site/page.php?lien=M&lien_page=1&id=1&retour=1&id_fiche=286

Anyway I'll report information related to my experience w/ this device using
ieee1394 too.


Regards,

-- 
wwp



