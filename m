From: Erik Andersen <andersen@codepoet.org>
Subject: Re: a userspace ioctl dilemna
Message-ID: <20040107222641.GA23648@codepoet.org>
Reply-To: andersen@codepoet.org
References: <1073511349.8161.21.camel@kino.dennedy.org> <20040107214213.GA22832@codepoet.org> <1073514031.8155.50.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1073514031.8155.50.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 14:27:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed Jan 07, 2004 at 05:20:31PM -0500, Dan Dennedy wrote:
> On Wed, 2004-01-07 at 16:42, Erik Andersen wrote:
> > On Wed Jan 07, 2004 at 04:35:50PM -0500, Dan Dennedy wrote:
> > > I have moved the popular userspace applications to the new ioctl scheme
> > > since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
> > > one situation. Due to a type check in some distributed <asm/ioctl.h>,
> > > the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from
> > > 
> > > #define VIDEO1394_TALK_QUEUE_BUFFER 	\
> > > 	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
> > > 		sizeof (struct video1394_queue_variable))
> > > 
> > > in kernels 2.4.21 and 2.4.22, to
> > > 
> > > #define VIDEO1394_TALK_QUEUE_BUFFER 	\
> > > 	_IOW ('#', 0x16, size_t)
> > > 
> > > in kernels 2.6.0 (and 2.4.23?)
> > > 
> > > Does anyone know of a workaround to make this change compatible between
> > > the two iterations, or if at all?
> > 
> > #undef _IOW then include either the 2.4.x definition of _IOW and
> > the 2.4.x definition of VIDEO1394_TALK_QUEUE_BUFFER, or include
> > the 2.6.x definition of _IOW and the 2.6.x definition of
> > VIDEO1394_TALK_QUEUE_BUFFER.
> 
> This does not work. As I dig into this deeper and understand the
> problem, I understand now the macros compute a numeric identifier for
> the ioctl call. So, basically, the numeric id has changed between
> versions and I am screwed

Umm, nope.  The numeric id for VIDEO1394_TALK_QUEUE_BUFFER is
constant in both cases.  The only thing that has changed is the
wrapper macros, which in 2.6.x add additional sanity checks for
ensuring you are passing in the right sort of stuff.

Please do spend a moment and carefully unwind the macros for
yourself if you don't believe me.

Or look at the asm.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



