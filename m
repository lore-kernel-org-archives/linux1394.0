From: "Matt Pujol" <mattp@lsil.com>
Subject: RH8 1394 Driver Question
Message-Id: <LCEIIHMNDMMNBIKJGOEKCEOBDDAA.mattp@lsil.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 15:46:02 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi,

I came across the following message on the Northern Colorado Linux UG.  I
told the guy to try grabbing the latest source, but in the case that he's
not a kernel hack I'm wondering if there's a "less hands-on" answer for him.

Has anybody tried the RH8 stock 1394 drivers yet?

Thanks in advance for any help.....here's the text of his message:

I'm having a problem with my new RH8 installation.  Upon reboot, the console
spews hundreds of these
messages before the kernel ever gets to the RC scripts:

ohci1394_0: Unrecoverable error, shutting down card!

Then, after I've logged in, and looked at the /var/log/messages, I see
*thousands* more of the same
message (kernel: ohci1394_0: Unrecoverable error, shutting down card!).  I
checked the
/var/log/boot.log, and strangely saw this:

rc.sysinit: Initializing firewire controller (ohci1394):  succeeded

Even as I type, the /var/log/messages is still reporting thousands of the
unrecoverable error
messages.  My system has a Pinnacle DV firewire card (with the on-board
video capture and conversion
stuff).  I've searched google several times, and could find nothing that
explains this problem or
how to solve it.  Can anyone suggest a solution (besides removing the card)?
Any kernel parameters
or new modules I can try?


/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/




