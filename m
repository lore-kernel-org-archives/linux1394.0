From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: selfid in bus reset behavior in ohci1394
Message-Id: <LCEIIHMNDMMNBIKJGOEKKEGHDFAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <3DE3EE09.9020206@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 15:52:02 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi Manfred/Dan,

Take a look at section 7.2.3 for a little more on this, as well as Annex C.

You might consider also using the SelfIDComplete event to signal the true
completion of the bus reset phase.  It gets set after a SubAction Gap
expires on the bus, which occurs after the selfid phase has completed.  The
problem with relying solely on the IDValid bit is that the PHY reports the
local node ID to the attached link at the same time it sends out it's selfid
packet.  If the bus is stable, this doesn't present a problem.  In some
instances though, like a reset storm, this may not actually be the end of
the bus reset phase.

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
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Manfred
Weihs
Sent: Tuesday, November 26, 2002 2:56 PM
To: Dan Dennedy
Cc: Linux1394dev
Subject: Re: selfid in bus reset behavior in ohci1394


Dan Dennedy wrote:
> So, I did some debugging:
> In ohci1394.c:irq_handler()'s selfIDComplete event handler (line 1956) I
> moved the "selfid_not_valid" label from near the bottom up to just after
> the call to handle_selfid().
>
> This seems to fix the problem for me with no apparant side effects, but
> I admit I don't know enough about the process and this code to fully
> understand the consequences. Can someone indicate if this a wrong move?

It is wrong, because you might call hpsb_selfid_complete with a wrong
phyid argument.
It is a weird problem. I thought (at least that is my interpretation of
table 5-18 of the ohci specification), that the iDValid flag is only
cleared, when there is a new bus reset in progress.
I have no clue. Is it possible, that we miss a selfid complete interrupt
for some reson?
Anyway, whatever the result will be, I think, we shall not add a sleep
into the bus reset handler. There must be a better solution.

Manfred



-------------------------------------------------------
This SF.net email is sponsored by: Get the new Palm Tungsten T
handheld. Power & Color in a compact size!
http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0002en
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




