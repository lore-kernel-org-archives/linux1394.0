From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Endianess Question?
Message-Id: <LCEIIHMNDMMNBIKJGOEKKEFBDIAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <3E667D47.2090801@goingware.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 15:24:11 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Michael D. Crawford" <crawford@goingware.com>, linux1394-devel@lists.sourceforge.net, Travis Griggs <tgriggs@keyww.com>

Hi,

Read page 3-14 thru 3-16 of the TSB12LV32 datasheet
http://www-s.ti.com/sc/ds/tsb12lv32-ep.pdf.  I'm sure you're find your issue
there.  You probably need to pay close attention to Table 3-13.
Unfortunately, you'll probably have to end up word-swapping all the register
access to get the data to line up properly.

Best Regards,

Matt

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

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Michael
D. Crawford
Sent: Wednesday, March 05, 2003 3:42 PM
To: linux1394-devel@lists.sourceforge.net
Subject: Re: Endianess Question?


One of my current clients just designed a board with a TI firewire chip.
When
he did, he was suprised to find that the chip's datasheet labeled the data
pins
backwards from the way it's normally done.  That is, the most significant
bit
was D0 and the least significant bit was D31.

I asked around about this for him, and was told that the data sheet was
correct, if unconventional.

Could something like that be your problem?

Mike
--
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.



-------------------------------------------------------
This SF.net email is sponsored by: Etnus, makers of TotalView, The debugger
for complex code. Debugging C/C++ programs can leave you feeling lost and
disoriented. TotalView can help you find your way. Available on major UNIX
and Linux platforms. Try it free. www.etnus.com
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




