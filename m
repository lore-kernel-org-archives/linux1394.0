Message-ID: <012f01c3fc92$f29a5050$e0c2aa84@fusion>
From: "Judd Tracy" <jtracy@ist.ucf.edu>
References: <9AB22454EB544F42AB0AEFF44DB325EF0AD03C@dlee2k05.ent.ti.com> <00f301c3fb15$fd0082e0$e0c2aa84@fusion> <1077811968.25979.369.camel@kino.dennedy.org>
Subject: Re: DAC-100 and Bus Resets.
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 10:15:03 2004
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I just noticed another issue with the DAC.  When I first turn the dac on it
is sitting on dv input and not doing anything.  When I issue an avc play
command the unit switches over to av input and then I start getting messages
from the driver saying "Current remote IRM is not 1394a-2000 compliant,
resetting...".  Only after forcing a bus reset by pulling the cable does
this message stop and I am able to receive dv from the unit.  Does anyone
know what is causing this problem.

----- Original Message ----- 
From: "Dan Dennedy" <dan@dennedy.org>
To: "Judd Tracy" <jtracy@ist.ucf.edu>
Cc: "Curran, Dominic" <dcurran@ti.com>; "Linux1394-Devel"
<linux1394-devel@lists.sourceforge.net>
Sent: Thursday, February 26, 2004 11:12 AM
Subject: Re: DAC-100 and Bus Resets.






