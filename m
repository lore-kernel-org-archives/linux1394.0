From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: building libraw
Message-ID: <20030221193943.A12249@morpheus>
References: <1045870464.3484.2519.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1045870464.3484.2519.camel@stevek>; from kinnebergsteve@acmsystems.com on Fri, Feb 21, 2003 at 03:34:20PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 16:40:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>, bcollins@debian.org

Ben, when you changed the ieee1394 ioctls you forgot to update
libraw. It's going to need to distribute ieee1394-ioctl.h and call the
new rawiso ioctls. I am really busy so I won't be able to work on this
for a few days, plus I can't run SVN trunk anymore to test it. Do you
have time to take care of this?

[ Steve, this is a separate problem from yours - I think you might
need to install libtool, autoconf, and/or automake - but you won't be
able to compile rawiso due to the ioctl changes ]

Regards,
Dan


* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> I think I'm missing something here.  I downloaded the latest libraw from
> svn so that I could try out some rawiso stuff with satsend/satget, but
> when I run autogen.sh, I get an error about it not being able to find
> ltmain.sh and configure.in.
> 
> I'm a bit of a newbie regarding autoconf/automake stuff so any help is
> greatly appreciated.  Below is the output from autogen.sh:
> 
> I am going to run ./configure with no arguments - if you wish 
> to pass any to it, please specify them on the ./autogen.sh command line.
> /usr/bin/m4: configure.in: No such file or directory
> automake: configure.ac: installing `./install-sh'
> automake: configure.ac: installing `./mkinstalldirs'
> automake: configure.ac: installing `./missing'
> configure.ac: 142: required file `./ltmain.sh' not found
> automake: Makefile.am: installing `./COPYING'
> autoconf: configure.in: No such file or directory
> ./autogen.sh: ./configure: No such file or directory
> 
> 
> Thanks,
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: SlickEdit Inc. Develop an edge.
> The most comprehensive and flexible code editor you can use.
> Code faster. C/C++, C#, Java, HTML, XML, many more. FREE 30-Day Trial.
> www.slickedit.com/sourceforge
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



