Subject: Fwd: 2.6.0 SBP2 problems (with xtra info - multiple controller
	problem?)
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
Message-Id: <1072732482.10539.12.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 29 13:14:00 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I just did some more digging into the problems mentioned below.
Whenever I chain all my firewire devices to either one of my FW
controllers (onboard VIA or via the Audigy card) I see them all
appearing in gscanbus (yes it still works!) nicely. The SBP-2 module
still can't logging to my CDRW drive, but this is one step closer.

When I divide my firewire devices between the two controllers the CDRW
devices just doesn't show up. It seems that the OHCI1394 module can't
even read the config rom! 

Does this mean there are problems with using two firewire controllers in
one system? Does the ohci1394 code somehow mix things up between two
firewire buses? As I mentioned before, it all works nicely with 2.4.

Hope we can iron out this problem.

Cheers,

Jurgen

-----Forwarded Message-----
> From: Jurgen Kramer <gtm.kramer@inter.nl.net>
> To: linux1394-user@lists.sourceforge.net
> Subject: 2.6.0 SBP2 problems
> Date: Sun, 28 Dec 2003 19:16:10 +0100
> 
> Hi,
> 
> With 2.6.0 I have a problem with one of my Firewire enclosures. I can
> not get the SBP-2 module to properly log in to the device. It always
> fails with 'ieee1394: sbp2: Error logging into SBP-2 device - login
> timed-out' messsages. Under 2.4 this enclosure works like a charm, and
> if I remember correctly it even worked with older 2.5/2.6.0-test
> releases.
> 
> I have to FW controllers, one is a onboard VIA, the other a Soundblaster
> Audigy based controller. Switching the cables between the working and
> not working enclosure doesn't help and switch from SMP to UP doesn't
> help either. I have tried compiling the SBP-2 module with debugging but
> this no longer works.
> 
> Any thoughts?
> 
> Jurgen
> 
> My setup:
> 
> VIA FW->Oxford FW-IDE bridge->Plextor IDE CDRW - doesnt' work
> Audigy FW->Oxford FW-IDE bridge-Iomega MO - works
> 
> When I switch the MO to the VIA onboard FW it also works like a charm.
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: IBM Linux Tutorials.
> Become an expert in LINUX or just sharpen your skills.  Sign up for IBM's
> Free Linux Tutorials.  Learn everything from the bash shell to sys admin.
> Click now! http://ads.osdn.com/?ad_id=1278&alloc_id=3371&op=click
> _______________________________________________
> mailing list Linux1394-user@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-user




