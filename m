Subject: Re: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
In-Reply-To: <4630E75F.2050807@s5r6.in-berlin.de>
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
	<1177521161.23048.179.camel@mn65-eggplant.htc.honeywell.com>
	<46309C02.6030404@s5r6.in-berlin.de>
	<1177598976.23048.229.camel@mn65-eggplant.htc.honeywell.com>
	<1177599701.23048.231.camel@mn65-eggplant.htc.honeywell.com>
	<4630E046.5020908@s5r6.in-berlin.de>
	<1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
	<4630E75F.2050807@s5r6.in-berlin.de>
Date: Fri, 27 Apr 2007 09:24:37 -0500
Message-Id: <1177683877.23048.279.camel@mn65-eggplant.htc.honeywell.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Thu, 2007-04-26 at 19:54 +0200, Stefan Richter wrote:
> > I suppose I could do something like this:
> > #if HAVE_VALGRIND_VALGRIND_H
> > # include <valgrind/memcheck.h>
> > # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
> > #  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> > # endif
> > #else
> > # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> > #endif

This should work ok for all cases.  According to the valgrind mailing
list the macros have changed a bit in the past year, so checking for the
presence of the header and then checking to see if the macro is defined
should take care of all cases.

> > 
> >> 
> >> BTW, in case that somebody removes your { } after if in the future, he
> >> would produce incorrect code.  That's why I suggested
> >> # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)  do {} while (0)
> >> 
> > 
> > Got it, wouldn't you want while(0) {}?  Or doesn't it matter?
> 
> Doesn't matter AFAICS.  Compilers should handle either form optimally.
> I just posted the do-while form because I'm used to it, as it is also
> useful for some non-empty macros.
> 
> BTW, what /I/ want doesn't matter; what Dan wants does. :-)
> 
So what does Dan want?



________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my empoyers



