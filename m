Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030417033206.14a82a15.philippe.gramoulle@mmania.com>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	 <20030415160530.2520c61c.akpm@digeo.com>
	 <20030416004933.GI16706@phunnypharm.org>
	 <20030416184528.19c20372.philippe.gramoulle@mmania.com>
	 <1050514375.589.1843.camel@stevek>
	 <20030417003031.2b603167.philippe.gramoulle@mmania.com>
	 <1050536111.1899.2246.camel@stevek>
	 <20030417015209.1da13235.philippe.gramoulle@mmania.com>
	 <1050541342.1903.2387.camel@stevek> <1050541758.1899.2394.camel@stevek>
	 <20030417033206.14a82a15.philippe.gramoulle@mmania.com>
Message-Id: <1050544059.13844.8.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 18:53:08 2003
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>, linux1394 <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-04-16 at 18:32, Philippe Gramoullé wrote:
> Hello,
> 
> On 16 Apr 2003 18:09:18 -0700
> Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
> 
>   | Oops, my bad.  The patch has a little bug (I don't currently have a 2.5
>   | kernel to compile against).
>   | 
>   | Remove any lines that set retval in PHY_test_packet().  That function
>   | doesn't return anything anyway so there is no need to set retval which
>   | isn't defined.
> 
> Ok, but i have this error when compiling :
> 
> make -f scripts/Makefile.build obj=drivers/ieee1394
>   gcc -Wp,-MD,drivers/ieee1394/.nodemgr.o.d -D__KERNEL__ -Iinclude -Wall -Wstrict-prototypes -Wno-trigraphs -O2 -fno-strict-aliasing -fno-common -pipe -mpreferred-stack-boundary=2 -march=pentium3 -Iinclude/asm-i386/mach-bigsmp -Iinclude/asm-i386/mach-default -nostdinc -iwithprefix include -DMODULE   -DKBUILD_BASENAME=nodemgr -DKBUILD_MODNAME=ieee1394 -c -o drivers/ieee1394/nodemgr.o drivers/ieee1394/nodemgr.c
> drivers/ieee1394/nodemgr.c: In function `PHY_test_packet':
> drivers/ieee1394/nodemgr.c:1515: warning: implicit declaration of function `NODE_ID_TO_NODE'
> drivers/ieee1394/nodemgr.c:1515: structure has no member named `nodeid'
> drivers/ieee1394/nodemgr.c:1518: `generation' undeclared (first use in this function)
> drivers/ieee1394/nodemgr.c:1518: (Each undeclared identifier is reported only once
> drivers/ieee1394/nodemgr.c:1518: for each function it appears in.)
> drivers/ieee1394/nodemgr.c:1522: `retval' undeclared (first use in this function)
> drivers/ieee1394/nodemgr.c:1524: syntax error before '}' token
> drivers/ieee1394/nodemgr.c:1530: warning: label `fail' defined but not used
> make[2]: *** [drivers/ieee1394/nodemgr.o] Error 1
> make[1]: *** [drivers/ieee1394] Error 2
> make: *** [drivers] Error 2
> 
> Where should be defined the NODE_ID_TO_NODE function ?

Sorry, that hack is too screwed up (that's what happens when I rush and
don't try things out).  I'll try to get one out that actually compiles
later (maybe tomorrow).

> Thanks,
> 
> Philippe
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




