Message-ID: <405C56EC.50102@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: autoconf macros checking for libraw1394
References: <40578450.6030909@ict.tuwien.ac.at> <4058E645.7080607@bitplanet.net> <405964B3.6080504@ict.tuwien.ac.at>
In-Reply-To: <405964B3.6080504@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 20 06:37:04 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs wrote:
...
> In fact I am wondering, what is the purpose of pkg-config. Since we 
> already have the m4 macro, I do not see an additional benefit of 
> pkg-config. Therefore if we remove one of both, I would rather remove 
> pkg-config, because the m4 macro works for more versions of libraw1394.

First, let me say I agree with everything Manish points out.  Especially 
the convenience for non-autotoolized projects or quick hacks is important.

The way I see it, pkg-config is the natural evolution of the m4-macros. 
  It easier to use both for package developers and library users.  The 
way it consolidates much of the logic from the m4 macros into the 
pkg-config program means that developers dont' have to 
write/copy-n-paste and maintain that again and users get a consistent 
behavior from their installed packages.

Another thing, which Manish also points out, is that it's easy to 
upgrade libraw1394.  There are no dependencies on kernel version or 
other libraries, so it's easy to ask people to upgrade.  If we make the 
next release 1.1.0 (and sync the version numbers), we can detect and 
reject earlier revision reliably.

I dont think there are many pre-0.9 installations left, and from 0.9 and 
forwards there has been no feature-regressions.  Do you have a situation 
just upgrading libraw1394 is infeasible?

> Well, I was thinking of modifying the m4 macro AC_LIB_RAW1394 to 
> something like this (I use C pseudo code, because I am not too much used 
> to m4):

Well, neither am I, and that's one of the reasons I like pkg-config: 
it's so easy to use :-)

Kristian



