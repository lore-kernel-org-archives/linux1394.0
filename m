From: Manish Singh <manish.singh@oracle.com>
Subject: Re: autoconf macros checking for libraw1394
Message-ID: <20040318113208.GA18909@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <40578450.6030909@ict.tuwien.ac.at> <4058E645.7080607@bitplanet.net> <405964B3.6080504@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <405964B3.6080504@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 18 04:17:45 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Kristian H?gsberg <krh@bitplanet.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 18, 2004 at 09:58:27AM +0100, Manfred Weihs wrote:
> Kristian H?gsberg wrote:
> >Manfred Weihs wrote:
> >>Obviously there are two ways intended (which both will not work as 
> >>they should):
> >>1) AC_LIB_RAW1394(0.10.0)
> >>2) PKG_CHECK_MODULES(LIBRAW1394, libraw1394 >= 0.10.0)
> >>
> >>I am wondering, why we are providing two ways for almost the same 
> >>purpose. Perhaps we should remove one of them.
> >
> >
> >Sure, that would be nice.  I added the pkg-config file, but didn't 
> >remove the m4 macros to maintain backwards-compatibility.  You have to 
> >use the m4 macros if you want to check for e.g. >= 0.6.0, since that 
> >version didn't have the pkg-config file.
> 
> In fact I am wondering, what is the purpose of pkg-config. Since we 
> already have the m4 macro, I do not see an additional benefit of 
> pkg-config. Therefore if we remove one of both, I would rather remove 
> pkg-config, because the m4 macro works for more versions of libraw1394.

pkg-config is the standard way of doing this stuff these days. If anything
the other .m4 macro should be removed.

With pkg-config you get convenience even if you don't use autoconf,
since one could also use pkg-config --cflags and --libs in a simple
Makefile or on the command line. You also get intermodule dependencies
if you need them, and the ability to get at individual configuration
variables.

pkg-config was introduced to get rid of all the redundancy of the
AC_LIB_FOO macros and foo-config scripts, since they all did basically
the same thing.

> >>2) We should also fix the libraw1394 macro to correctly detect 
> >>installed versions of libraw1394 0.10.0 and 0.10.1 as the correct 
> >>versions. To achieve this, we probably will have to add checks for 
> >>functions which were added in these versions.
> >
> >
> >But if you make a dist tarball from a system with libraw1394-0.10.0, the 
> >configure script in that release would still report 0.10.0 and 0.10.1 as 
> >1.0.0... of course you could just avoid that.
> 
> Well, I was thinking of modifying the m4 macro AC_LIB_RAW1394 to 
> something like this (I use C pseudo code, because I am not too much used 
> to m4):
 
I don't think it's worth doing contortions to support the old, broken
versions. libraw1394 isn't very large, nor requires a ton of dependencies,
so using a current version shouldn't be a problem for users.

-Manish



