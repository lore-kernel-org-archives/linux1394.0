From: "Aadu Karu" <fuppel@hot.ee>
Subject: Re: sbp2 kernel 2.6.9 trouble
Message-ID: <cm50pn$1ue$1@sea.gmane.org>
References: <1098984695.3914.11.camel@localhost> <200410291448.49676.Andreas.Klauer@metamorpher.de> <cltra3$o7u$1@sea.gmane.org> <200410292032.59285.Andreas.Klauer@metamorpher.de>
Reply-To: "Aadu Karu" <fuppel@hot.ee>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  1 01:55:19 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

No luck :(
Still have an "error logging into SBP-2 device - login timed-out"
Error code 16 message disappear.

Regards,
Aadu

> to make it work you have to change ieee1394_types.h:
>
> Replace the following line
>           CLEAR_BITMAP((_tp)->pool, 64);          \
> with this one
>    memset((_tp)->pool, 0, BITS_TO_LONGS(64)*sizeof(unsigned long)); \
>
> Otherwise the 2.6.2 sbp2 won't compile in newer 2.6.x kernels. I don't 
> know
> about using SBP2 as a module. I compiled it directly into the kernel. And
> I don't know if the non-SBP2 ieee1394 stuff will compile. So don't select
> unnecessary things.
>
> There seem to be so many people with this problem, isn't there anyone with
> even a little kernel programming experience who can fix this for real?






