From: t-stop@gmx.de
MIME-Version: 1.0
References: <000401c43127$7e1557b0$0100a8c0@d20317.tjgo.com>
Subject: RE: Newbie question
Message-ID: <11335.1083669343@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 04:17:01 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Cesar <cdc.cdc@terra.com.br>

Hi,

well I don't think dvgrab can send the data back to your device, but 
it saves the data straight to a file. Hopefully without any copying action
:) What's your project all about? If your are about to write some
GPLish code you could just change the dvgrab code for your needs.

Matthias


>  Thanks for the reply! Can dvgrab send the images straight to the
> firewire HD? Without the computer having to load the info in memory and
> sending it again in the 1394 bus?
> 
> 
> -----Original Message-----
> From: t-stop@gmx.de [mailto:t-stop@gmx.de] 
> Sent: segunda-feira, 3 de maio de 2004 11:11
> To: Cesar
> Subject: Re: Newbie question
> 
> 
> Hi Cesar,
> 
> A good point to start is to look at linux1394.org and to search this
> mailing list archive and to look at the source code of libraw1394.
> Furthermore you can take a look at the raw-lib documentation on
> linux1394.org (it's kind of old, but you can ask specific questions here
> on the mailing list). Your project should be pretty easy to code :)
> since there re some proggies like this (e.g. dvgrab).
> 
> yours
> Matthias 
> 
> > Hi!
> > 
> > I'm new in the mailing list and to 1394 development. So I'm looking 
> > for pointers and info on how to solve my problem. I hope you can help 
> > me!
> > 
> > I have in a bus a dv camera and a hard disk. What I want to do is to 
> > record from the camera directly to the HD, but I have to know when 
> > each frame comes cause I'll need this timestamp information later. Is 
> > this possible? Or to get the time I'll need the computer to process 
> > the packets? Where can I find info about how to do it?
> > 
> > Thanks very much.
> > 
> > Cesar
> > 
> > 
> > "The following sentence is true.
> > The preceding sentence is false."
> >                 -- A strange loop
> > 
> > 




