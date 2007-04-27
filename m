From: Dan Dennedy <dan@dennedy.org>
Subject: Re: valgrind and libraw1394
Date: Fri, 27 Apr 2007 11:12:15 -0700
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<4630E046.5020908@s5r6.in-berlin.de>
	<1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
In-Reply-To: <1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
MIME-Version: 1.0
Message-Id: <200704271112.15530.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jon Schewe <jon.schewe@honeywell.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Thursday 26 April 2007 10:36 am, Jon Schewe wrote:
> On Thu, 2007-04-26 at 19:24 +0200, Stefan Richter wrote:
> > Jon Schewe wrote:
> > ...
> >
> > > --- src/readwrite.c	(revision 171)
> > > +++ src/readwrite.c	(working copy)
> > > @@ -30,7 +30,13 @@
> > >  #include "kernel-raw1394.h"
> > >  #include "raw1394_private.h"
> > >
> > > +#if HAVE_VALGRIND_VALGRIND_H
> > > +# include <valgrind/memcheck.h>
> > > +#else
> > > +# define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)
> > > +#endif
> >
> > ...
> >
> > > +        if(!errno) {
> > > +          VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(result,
> > > sizeof(quadlet_t)); +        }
> >
> > Could it be that VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE is only
> > defined in certain newer versions of valgrind?  Valgrind 2.4 doesn't
> > seem to have it, according to a quick glance at their websvn.
>
> Yes, that was added somewhere in 2.x, current is 3.2.x.  Is that a problem?
>  I suppose I could do something like this: #if HAVE_VALGRIND_VALGRIND_H
> # include <valgrind/memcheck.h>
> # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
> #  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> # endif
> #endif

Looks fine to me.

> > BTW, in case that somebody removes your { } after if in the future, he
> > would produce incorrect code.  That's why I suggested
> > # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)  do {} while (0)
>
> Got it, wouldn't you want while(0) {}?  Or doesn't it matter?

It doesn't matter. I will be using "do {} while(0)" since that is what is used 
in the above amendment to the patch.

> > ...
> >
> > > --- configure.ac	(revision 171)
> > > +++ configure.ac	(working copy)
> > > @@ -24,6 +24,8 @@
> > >  AC_SUBST(lt_revision)
> > >  AC_SUBST(lt_age)
> > >
> > > +dnl Check to see if valgrind is available
> > > +AC_CHECK_HEADERS(valgrind/valgrind.h)
> >
> > Will this automatically add a ./configure option to disable building
> > with valgrind support if valgrind.h is installed?  If not, would anybody
> > want such an option?
>
> I don't know why you would want such an option, but I just checked and
> it doesn't give that option in the help for configure.  The macros are
> supposed to be smart about if they're really running inside valgrind or
> not.

I'll add an autoconf macro to disable it.

Thank you for the contribution.

-- 
+-DRD-+



