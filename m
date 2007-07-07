Message-ID: <468F7B75.70207@s5r6.in-berlin.de>
Date: Sat, 07 Jul 2007 13:39:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to build libraw1394 from source
References: <468F389D.2010406@ai.sri.com> <468F6352.7080908@s5r6.in-berlin.de>
	<468F71C0.8040200@s5r6.in-berlin.de>
In-Reply-To: <468F71C0.8040200@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Kurt Konolige <konolige@AI.SRI.COM>

I wrote:
> I believe one proceeds with
> $ aclocal
> $ autoconf
> $ automake --add-missing
[...]
> config.status: error: cannot find input file: config.h.in

Same with libraw1394 from svn, version 172.

If I run autoconf immediately after a fresh checkout, I get:

$ autoconf-2.13
autoconf: configure.in: No such file or directory

$ autoconf
configure.ac:5: error: possibly undefined macro: AM_CONFIG_HEADER
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:8: error: possibly undefined macro: AM_INIT_AUTOMAKE
configure.ac:11: error: possibly undefined macro: AC_PROG_LIBTOOL

> I used to be able to
> build Dan's tarballs or svn.linux1394.org checkouts on Mandrake 10.1.

Also on Gentoo a few months ago.

And I still can "autoconf; ./configure; make" libraw1394-1.2.1.
-- 
Stefan Richter
-=====-=-=== -=== --===
http://arcgraph.de/sr/



