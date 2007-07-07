Message-ID: <468F71C0.8040200@s5r6.in-berlin.de>
Date: Sat, 07 Jul 2007 12:58:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: How to build libraw1394 from source (was Re: new stack)
References: <468F389D.2010406@ai.sri.com> <468F6352.7080908@s5r6.in-berlin.de>
In-Reply-To: <468F6352.7080908@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>, Dan Dennedy <dan@dennedy.org>, =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> ^1) git clone git://people.freedesktop.org/~krh/libraw1394
>     cd libraw1394/
>     git merge origin/juju

I believe one proceeds with
$ aclocal
$ autoconf
$ automake --add-missing

This gives me
configure.ac:11: installing `./config.sub'
configure.ac:8: installing `./missing'
configure.ac:8: installing `./install-sh'
configure.ac:11: installing `./config.guess'
juju/Makefile.am: installing `./depcomp'
configure.ac:5: required file `config.h.in' not found
configure.ac:11: required file `./ltmain.sh' not found

When I then run ./configure for the first time on Gentoo, I get
checking for a BSD-compatible install... /usr/bin/install -c
[...]
checking for strip... strip
checking for correct ltmain.sh version... sed: can't read ./ltmain.sh:
No such file or directory
no
configure: error:

*** [Gentoo] sanity check failed! ***
*** libtool.m4 and ltmain.sh have a version mismatch! ***
*** (libtool.m4 = 1.5.22, ltmain.sh = ) ***

Please run:

  libtoolize --copy --force

if appropriate, please contact the maintainer of this
package (or your distribution) for help.


So I run libtoolize and can proceed with ./configure.

$ ./configure --help
$ ./configure --with-juju-dir=/usr/src/linux/include

This gives me
checking for a BSD-compatible install... /usr/bin/install -c
[...]
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
configure: creating ./config.status
config.status: error: cannot find input file: Makefile.in


Dan or Kristian, how do I build libraw1394 again?  I used to be able to
build Dan's tarballs or svn.linux1394.org checkouts on Mandrake 10.1.
Is it a toolchain problem?  On Gentoo I have:

aclocal       aclocal-1.4   aclocal-1.6   aclocal-1.8
aclocal-1.10  aclocal-1.5   aclocal-1.7   aclocal-1.9

(aclocal == aclocal-1.10)

autoconf       autoconf-2.13  autoconf-2.61

(autoconf == 2.61)

automake       automake-1.4   automake-1.6   automake-1.8
automake-1.10  automake-1.5   automake-1.7   automake-1.9

(automake == automake-1.10)


I did one test with
$ aclocal-1.9
$ autoconf
$ automake-1.9 --add-missing
$ ./configure

which ended in

[...]
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libraw1394.pc
config.status: creating libraw1394.spec
config.status: creating src/Makefile
config.status: creating juju/Makefile
config.status: creating tools/Makefile
config.status: creating doc/Makefile
config.status: creating doc/testlibraw.1
config.status: creating doc/sendiso.1
config.status: creating doc/dumpiso.1
config.status: creating doc/isodump.5
config.status: creating debian/Makefile
config.status: error: cannot find input file: config.h.in


-1.8, -1.7, -1.6, -1.5, -1.4 don't succeed either.
-- 
Stefan Richter
-=====-=-=== -=== --===
http://arcgraph.de/sr/



