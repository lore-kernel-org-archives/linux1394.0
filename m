From: Dan Dennedy <dan@dennedy.org>
Subject: Re: valgrind and libraw1394
Date: Tue, 29 May 2007 22:37:23 -0700
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<4630E75F.2050807@s5r6.in-berlin.de>
	<1177683877.23048.279.camel@mn65-eggplant.htc.honeywell.com>
In-Reply-To: <1177683877.23048.279.camel@mn65-eggplant.htc.honeywell.com>
MIME-Version: 1.0
Message-Id: <200705292237.24131.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jon Schewe <jon.schewe@honeywell.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Friday 27 April 2007 07:24, Jon Schewe wrote:
> On Thu, 2007-04-26 at 19:54 +0200, Stefan Richter wrote:
> > > I suppose I could do something like this:
> > > #if HAVE_VALGRIND_VALGRIND_H
> > > # include <valgrind/memcheck.h>
> > > # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
> > > #  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> > > # endif
> > > #else
> > > # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> > > #endif
>
> This should work ok for all cases.  According to the valgrind mailing
> list the macros have changed a bit in the past year, so checking for the
> presence of the header and then checking to see if the macro is defined
> should take care of all cases.
>
> > >> BTW, in case that somebody removes your { } after if in the future, he
> > >> would produce incorrect code.  That's why I suggested
> > >> # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)  do {} while
> > >> (0)
> > >
> > > Got it, wouldn't you want while(0) {}?  Or doesn't it matter?
> >
> > Doesn't matter AFAICS.  Compilers should handle either form optimally.
> > I just posted the do-while form because I'm used to it, as it is also
> > useful for some non-empty macros.
> >
> > BTW, what /I/ want doesn't matter; what Dan wants does. :-)
>
> So what does Dan want?

The patch is now applied to SVN with the above macro changes and the addition 
of a --with-valgrind configure option.



