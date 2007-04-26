Subject: Re: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
In-Reply-To: <4630E046.5020908@s5r6.in-berlin.de>
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
	<1177521161.23048.179.camel@mn65-eggplant.htc.honeywell.com>
	<46309C02.6030404@s5r6.in-berlin.de>
	<1177598976.23048.229.camel@mn65-eggplant.htc.honeywell.com>
	<1177599701.23048.231.camel@mn65-eggplant.htc.honeywell.com>
	<4630E046.5020908@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 12:36:17 -0500
Message-Id: <1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Thu, 2007-04-26 at 19:24 +0200, Stefan Richter wrote:
> Jon Schewe wrote:
> ...
> > --- src/readwrite.c	(revision 171)
> > +++ src/readwrite.c	(working copy)
> > @@ -30,7 +30,13 @@
> >  #include "kernel-raw1394.h"
> >  #include "raw1394_private.h"
> >  
> > +#if HAVE_VALGRIND_VALGRIND_H
> > +# include <valgrind/memcheck.h>
> > +#else
> > +# define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)
> > +#endif
> ...
> > +        if(!errno) {
> > +          VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(result, sizeof(quadlet_t));
> > +        }
> 
> Could it be that VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE is only
> defined in certain newer versions of valgrind?  Valgrind 2.4 doesn't
> seem to have it, according to a quick glance at their websvn.

Yes, that was added somewhere in 2.x, current is 3.2.x.  Is that a problem?  I suppose I could do something like this:
#if HAVE_VALGRIND_VALGRIND_H
# include <valgrind/memcheck.h>
# ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
#  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
# endif
#endif

> 
> BTW, in case that somebody removes your { } after if in the future, he
> would produce incorrect code.  That's why I suggested
> # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)  do {} while (0)
> 

Got it, wouldn't you want while(0) {}?  Or doesn't it matter?

> ...
> > --- configure.ac	(revision 171)
> > +++ configure.ac	(working copy)
> > @@ -24,6 +24,8 @@
> >  AC_SUBST(lt_revision)
> >  AC_SUBST(lt_age)
> >  
> > +dnl Check to see if valgrind is available
> > +AC_CHECK_HEADERS(valgrind/valgrind.h)
> 
> Will this automatically add a ./configure option to disable building
> with valgrind support if valgrind.h is installed?  If not, would anybody
> want such an option?
I don't know why you would want such an option, but I just checked and
it doesn't give that option in the help for configure.  The macros are
supposed to be smart about if they're really running inside valgrind or
not.


________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my empoyers



