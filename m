From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Newbie Setup Questions - Re: threaded set port that	breaks	example
Message-ID: <20030202180634.A25007@morpheus>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus> <1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla> <20030201162741.B22241@morpheus> <1044146355.1413.20.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1044146355.1413.20.camel@Godzilla>; from markknecht@attbi.com on Sat, Feb 01, 2003 at 04:39:14PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 15:07:49 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (markknecht@attbi.com) wrote:
>    Am I back to this issue we discussed some weeks ago where I have to
> build a completely new kernel to use this stuff? I fear the answer is
> yes.

Well, you need to build new modules at least (ieee1394.o, ohci1394.o,
and raw1394.o). And in order to build new modules you must have a
kernel source tree that is configured identically to the kernel you
are running. (i.e. after the 'make config' step)

The reason you need a configured source tree is that the modules need
to be customized for whether you are running a UP or SMP kernel,
whether pre-empt is enabled, etc...

>    I then try running 'make modules' from the top of the source code
> tree and fail:
> make -C ieee1394 modules
> make[2]: Entering directory
> `/usr/src/linux-2.4.19-1.ll/drivers/ieee1394'
> make[2]: *** No rule to make target `modules'.  Stop.

OK, there seems to be some problem with the Makefiles as they
integrate into a 2.4 kernel tree. I have not seen this error myself,
but I've been using the same 2.4 kernel tree for a long, long time.

[ the reason for this problem is that our SVN trunk code is primarily
designed for kernel 2.5 - in fact we officially do not support 2.4
anymore. However, many of us still depend on kernel 2.4 for various
reasons, so I am interested in making it possible to use the SVN trunk
on 2.4. ]

Here is something to try: before unpacking the new ieee1394 tarball,
configure and compile the ieee1394 drivers that are included with the
regular 2.4 kernel. These modules will not support rawiso, but
this step should leave you with a valid Makefile in drivers/ieee1394.
Then copy the new sources (.c/.h) into drivers/ieee1394 but don't copy
any of the Make* files. This should work I think...

Regards,
Dan



