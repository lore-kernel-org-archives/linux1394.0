Message-ID: <4630E75F.2050807@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 19:54:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: valgrind and libraw1394
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>	
	<1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>	
	<1177521161.23048.179.camel@mn65-eggplant.htc.honeywell.com>	
	<46309C02.6030404@s5r6.in-berlin.de>	
	<1177598976.23048.229.camel@mn65-eggplant.htc.honeywell.com>	
	<1177599701.23048.231.camel@mn65-eggplant.htc.honeywell.com>	
	<4630E046.5020908@s5r6.in-berlin.de>
	<1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
In-Reply-To: <1177608977.23048.257.camel@mn65-eggplant.htc.honeywell.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jon Schewe <jon.schewe@honeywell.com>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Jon Schewe wrote:
> On Thu, 2007-04-26 at 19:24 +0200, Stefan Richter wrote:
>> Could it be that VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE is only
>> defined in certain newer versions of valgrind?  Valgrind 2.4 doesn't
>> seem to have it, according to a quick glance at their websvn.
> 
> Yes, that was added somewhere in 2.x, current is 3.2.x.  Is that a problem?

I don't know; I have no idea how likely it is that people have headers
from the older valgrind versions installed.

> I suppose I could do something like this:
> #if HAVE_VALGRIND_VALGRIND_H
> # include <valgrind/memcheck.h>
> # ifndef VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE
> #  define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n) do {} while(0)
> # endif
> #endif
> 
>> 
>> BTW, in case that somebody removes your { } after if in the future, he
>> would produce incorrect code.  That's why I suggested
>> # define VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(m, n)  do {} while (0)
>> 
> 
> Got it, wouldn't you want while(0) {}?  Or doesn't it matter?

Doesn't matter AFAICS.  Compilers should handle either form optimally.
I just posted the do-while form because I'm used to it, as it is also
useful for some non-empty macros.

BTW, what /I/ want doesn't matter; what Dan wants does. :-)

>> > +dnl Check to see if valgrind is available
>> > +AC_CHECK_HEADERS(valgrind/valgrind.h)
>> 
>> Will this automatically add a ./configure option to disable building
>> with valgrind support if valgrind.h is installed?  If not, would anybody
>> want such an option?
> I don't know why you would want such an option, but I just checked and
> it doesn't give that option in the help for configure.  The macros are
> supposed to be smart about if they're really running inside valgrind or
> not.

They insert some assembler code, don't they?  (Alas I can't find a web
interface to a valgrind 3.x repo.)  Perhaps somebody wants to build a
libraw1394 binary for distribution and wants to strip such code off,
even if it is harmless outside valgrind.
-- 
Stefan Richter
-=====-=-=== -=-- ==-=-
http://arcgraph.de/sr/



