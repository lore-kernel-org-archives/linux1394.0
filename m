Subject: Re: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
In-Reply-To: <46309C02.6030404@s5r6.in-berlin.de>
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
	<1177521161.23048.179.camel@mn65-eggplant.htc.honeywell.com>
	<46309C02.6030404@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 08:25:58 -0500
Message-Id: <1177593958.23048.215.camel@mn65-eggplant.htc.honeywell.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Thu, 2007-04-26 at 14:33 +0200, Stefan Richter wrote:
> Jon Schewe wrote:
> > You will need to include valgrind/memcheck.h and
> > valgrind/valgrind.h in your distribution or have autoconf check for
> > these at compile time.  Compiling the macros in and then distributing to
> > a system without valgrind will work just fine.
> 
> Would you be willing to implement a have-valgrind check for libraw1394's
> autoconf facility?  And perhaps a command line option for ./configure too.
> 
I can try, although I've never written anything with autoconf.

> Besides that, I cannot comment on the technical side but I have some
> style-related comments:
> 
> > --- ./src/readwrite.c.orig	2004-11-10 17:39:00.000000000 -0600
> > +++ ./src/readwrite.c	2007-04-25 11:36:07.184791000 -0500
> > @@ -30,6 +30,7 @@
> >  #include "kernel-raw1394.h"
> >  #include "raw1394_private.h"
> >  
> > +#include <valgrind/memcheck.h>
> >  
> >  int raw1394_start_read(struct raw1394_handle *handle, nodeid_t node,
> >                         nodeaddr_t addr, size_t length, quadlet_t
> > *buffer,
> 
> #ifdef HAVE_VALGRIND
> # include <valgrind/memcheck.h>
> #else
> # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)    do {} while (0)
> #endif

Instead of this I would just put the #ifdef HAVE_VALGRIND around all of
the calls, or would you prefer to the the macro calls in there and
define the macro to do nothing?

> This is not your fault, but the SYNCFUNC_BODY macro is a fine example
> how *not* to use the C preprocessor.  This should be a function, or
> the code should just be written out everywhere.  IMO.
> 
Agreed, I was just trying to keep the changes as minimal as possible.

> > @@ -235,7 +239,13 @@
> >          err = raw1394_start_read(handle, node, addr, length, buffer, 
> >                                   (unsigned long)&rh);
> >  
> > -        SYNCFUNC_BODY;
> > +        SYNCFUNC_BODY_WO_RETURN;
> > +        // let valgrind know what's going on
> > +        if(!errno) {
> > +          VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(buffer, length);
> > +        }
> > +           
> > +        return (errno ? -1 : 0);
> >  }
> >  
> >  int raw1394_write(struct raw1394_handle *handle, nodeid_t node,
> > nodeaddr_t addr,
> 
> The comment is superfluous.
Ok, point taken.

> Also, I don't know what the prevalent style in libraw1394 is, but I
> think the if block should rather look like
> 
> 	if (!errno)
> 		VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(buffer, length);
> or
> 	if (!errno) {
> 		VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(buffer, length);
> 	}

Personally I prefer the later as it helps to avoid errors when adding or
commenting out code.

> Your mailer added some lines wraps.

That could be.  Next time I'll just attach the patch to avoid this.


________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my empoyers



