Subject: Re: multiple LUN support?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030309200047.A949@telecoma.net>
References: <20030309200047.A949@telecoma.net>
Message-Id: <1047309479.2267.12.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 07:21:12 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: iowa@gmx.net
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Thanks for raising the issue again. My current client has a Powerfile
DVD changer they would like me to get working--at a lower priority to
some other tasks, though. I don't have any more information to add at
the moment, however.

On Sun, 2003-03-09 at 23:00, iowa@gmx.net wrote:
> hello,
> 
> i have problems getting the second harddrive recognized
> under the following setup:
> 
> 1 x external firewire enclosure (Oxford 911)
> 2 x seagate barracuda V 120gb harddrives
> redhat rawhide 2.4.20-2.9
> ohci1394: $Rev: 693 $
> TSB12LV26 ohci pci firewire card
> 
> i can access the first(?) harddrive without any problems
> and both show up under windows xp, where i get the harddrives
> recognized as:
> 
> Oxford 911G IEEE 1394 SBP2 Device at LUN 0
> Unknown Vendor and Model IEEE 1394 SBP2 Device at LUN 1
> 
> it was pointed out to me on linux1394-user that multiple
> LUNs per device might not be supported in the 2.4 1394
> branch.
> 
> i found an older thread about this topic, but it is 
> unclear if that code made it into the main branch.
> 
> http://www.geocrawler.com/mail/thread.php3?subject=sbp2+multi-LUN+for+DVD+jukebox&list=2711
> 
> any other pointers about multiple LUNs support?
> 
> cheers,
> -iowa
> 





