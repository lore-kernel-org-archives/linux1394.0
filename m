Message-ID: <4058E645.7080607@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: autoconf macros checking for libraw1394
References: <40578450.6030909@ict.tuwien.ac.at>
In-Reply-To: <40578450.6030909@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 16:00:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs wrote:
> Since I am preparing a new release of my 1394commander tool, I wanted to 
> make my configure.in cleanly checking for libraw1394 0.10.0 or higher. 
> Unfortunately it turned out, that this is no trivial tasks. It seems 
> that there are three possibilities to achieve this goal, which all have 
> some weaknesss.
> 
> Obviously there are two ways intended (which both will not work as they 
> should):
> 1) AC_LIB_RAW1394(0.10.0)
> 2) PKG_CHECK_MODULES(LIBRAW1394, libraw1394 >= 0.10.0)
> 
> I am wondering, why we are providing two ways for almost the same 
> purpose. Perhaps we should remove one of them.

Sure, that would be nice.  I added the pkg-config file, but didn't 
remove the m4 macros to maintain backwards-compatibility.  You have to 
use the m4 macros if you want to check for e.g. >= 0.6.0, since that 
version didn't have the pkg-config file.

> The main problem of approach 2 is that it only (kind of) works with 
> libraw1394 0.10.1 or higher. Therefore it is no option for application 
> requiring libraw1394 0.9 or 0.10.0.
> The main problem of approach 1 is that it does not work with libraw1394 
> 0.10.0. Because of a bug in Makefile.am of this version, the file 
> version.c (which is required for the check) is not compiled into the 
> library.
> 
> The problem of both approaches is, that both check for the variable 
> VERSION defined by configure. This variable is set to 1.0.0 since 
> revision 82 (i.e. somewhere between 0.9 and 0.10.0). Therefore a program 
> requiring libraw1394 0.10.0 or higher would have to use
> AC_LIB_RAW1394(1.0.0)
> or
> PKG_CHECK_MODULES(LIBRAW1394, libraw1394 >= 1.0.0)

Ugh, that's nasty.  I wasn't aware of this, but apparently it's been 
like that since october 2002.

> Of course it is a bit confusing for the user, when he sees a message 
> "checking for libraw1394 >= 1.0.0". Furthermore it is not possible to 
> specifically check for libraw1394 0.10.1 or higher.
> 
> My solution was to check for a function which I know, that it was 
> introduced in 0.10.0 (and in fact on function which is the reason that I 
> require at least this version):
> 3) AC_CHECK_LIB(raw1394, raw1394_phy_packet_write,,AC_MSG_ERROR(need 
> libraw1394 0.10.0 or later))
> 
> To solve the currently problematic situation, I think two tasks have to 
> be performed:
> 1) Synchronize the version number in configure.in with the version 
> number of the package. Since I do not think, that it is a good idea to 
> decrease the number reported by configure, we would have to release a 
> libraw1394 1.1.0 or something like this.

Yeah, we can't decrease the version number now, and the package version 
number should definately match the version number in configure.ac.  So 
it's 1.1.0 for the next release.

> 2) We should also fix the libraw1394 macro to correctly detect installed 
> versions of libraw1394 0.10.0 and 0.10.1 as the correct versions. To 
> achieve this, we probably will have to add checks for functions which 
> were added in these versions.

But if you make a dist tarball from a system with libraw1394-0.10.0, the 
configure script in that release would still report 0.10.0 and 0.10.1 as 
1.0.0... of course you could just avoid that.

> comments please!

It sucks, but it's a good thing you brought it up.

Kristian



