From: t-stop@gmx.de
MIME-Version: 1.0
References: <1118537694.11650.25.camel@localhost.localdomain>
Subject: Re: config ROM access by libraw1394 (was Re: SBP-2 target implementation)
Message-ID: <3067.1118729213@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 13 23:07:40 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

> > Why not
> > 1. add the new API,
> > 2. keep 50% of the old API in the long run (raw1394_get_config_rom),
> > 3. immediately deprecate the other 50% (raw1394_update_config_rom),
> >     add warnings at compile time and run time of programs and of the
> >     driver (cpp directives in libraw1394/raw1394.h, output to stderr,
> >     output to syslog),
> > 4. remove raw1394_update_config_rom in a few years?
> > 
> > The 3rd step could even be done before the 1st step. :-)
> 
> That's all fine by me.  In fact the patch I created did not change the
> old API.  The problem occurs when a program that uses the new API starts
> after a program that uses the old API is running.

The proposed procedure sounds pretty liberal to me and it shouldn't harm
anything that bad. So I'd like to see the new CROM Api in libraw too :)

best regards
Matthias



