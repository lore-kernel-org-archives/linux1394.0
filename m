Subject: Re: AW: Problems with new rawISO - API.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <JLEJKDDDJJPLMPDKAIMOAEACCBAA.kuebler@ira.uka.de>
References: <JLEJKDDDJJPLMPDKAIMOAEACCBAA.kuebler@ira.uka.de>
Message-Id: <1038333233.19637.343.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 10:03:05 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carsten =?ISO-8859-1?Q?K=FCbler?= <kuebler@ira.uka.de>
Cc: "Linux1394-Devel@Lists.     Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-26 at 12:08, Carsten Kübler wrote:
> > > I tried to use the new raw1394 iso API. I use the attached two
> > programs from
> > > this mailinglist.
> >
> > Your problem is the use of start_on_cycle, second parameter to
> > raw1394_iso_xmit_start() in ISOPutter.c. Change it from 50 to -1, and it
> > iterates.
> Thanks, but the ISOGetter doesn't receive a package, because the sender
> (ISOPutter.c)
> prints
> 
> iterate
> In handler
> iterate
> In Handler
> Dropped packets!

Change the return in your ISOPutter callback to return 0 instead of 1.

> Only the first call of the handler generates no dropped packets. dumpiso
> receives no iso package.

I have not been testing with dumpiso. I don't know it that well. Neither
ISOGetter or dumpiso seems to works on the same machine, so I have to do
some more work to test it across machines.

In general, things seem to work okay for me in the new rawiso api. I am
successfully using it to receive and transmit mpeg and to receive DV.
Transmitting DV is not yet working for me.






