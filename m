Subject: Re: Newbie Setup Questions - Re: threaded set port
	that	breaks	example
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030202180634.A25007@morpheus>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus>
	<1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla>
	<20030201162741.B22241@morpheus> <1044146355.1413.20.camel@Godzilla> 
	<20030202180634.A25007@morpheus>
Message-Id: <1044229348.1307.14.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 15:44:40 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Dan,
   You almost have me convinced that I need to build my own kernel
again, but it would be absolutely disastrous as I have Alsa sound
support built into the kernel, but other parts supplied RPMs, and
installing a new kernel would likely force me into learning to build
RPMs. Such a bummer.

   It will take me a while to try out your suggestions. I will and will
write back in a few days.

Thanks,
Mark

On Sun, 2003-02-02 at 15:06, Dan Maas wrote:
> * Mark Knecht (markknecht@attbi.com) wrote:
> >    Am I back to this issue we discussed some weeks ago where I have to
> > build a completely new kernel to use this stuff? I fear the answer is
> > yes.
> 
> Well, you need to build new modules at least (ieee1394.o, ohci1394.o,
> and raw1394.o). And in order to build new modules you must have a
> kernel source tree that is configured identically to the kernel you
> are running. (i.e. after the 'make config' step)
> 
> The reason you need a configured source tree is that the modules need
> to be customized for whether you are running a UP or SMP kernel,
> whether pre-empt is enabled, etc...
> 
> >    I then try running 'make modules' from the top of the source code
> > tree and fail:
> > make -C ieee1394 modules
> > make[2]: Entering directory
> > `/usr/src/linux-2.4.19-1.ll/drivers/ieee1394'
> > make[2]: *** No rule to make target `modules'.  Stop.
> 
> OK, there seems to be some problem with the Makefiles as they
> integrate into a 2.4 kernel tree. I have not seen this error myself,
> but I've been using the same 2.4 kernel tree for a long, long time.
> 
> [ the reason for this problem is that our SVN trunk code is primarily
> designed for kernel 2.5 - in fact we officially do not support 2.4
> anymore. However, many of us still depend on kernel 2.4 for various
> reasons, so I am interested in making it possible to use the SVN trunk
> on 2.4. ]
> 
> Here is something to try: before unpacking the new ieee1394 tarball,
> configure and compile the ieee1394 drivers that are included with the
> regular 2.4 kernel. These modules will not support rawiso, but
> this step should leave you with a valid Makefile in drivers/ieee1394.
> Then copy the new sources (.c/.h) into drivers/ieee1394 but don't copy
> any of the Make* files. This should work I think...
> 
> Regards,
> Dan
> 
> 
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel





