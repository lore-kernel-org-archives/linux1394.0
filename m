Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040107214213.GA22832@codepoet.org>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
Message-Id: <1073514031.8155.50.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 14:21:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-07 at 16:42, Erik Andersen wrote:
> On Wed Jan 07, 2004 at 04:35:50PM -0500, Dan Dennedy wrote:
> > I have moved the popular userspace applications to the new ioctl scheme
> > since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
> > one situation. Due to a type check in some distributed <asm/ioctl.h>,
> > the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from
> > 
> > #define VIDEO1394_TALK_QUEUE_BUFFER 	\
> > 	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
> > 		sizeof (struct video1394_queue_variable))
> > 
> > in kernels 2.4.21 and 2.4.22, to
> > 
> > #define VIDEO1394_TALK_QUEUE_BUFFER 	\
> > 	_IOW ('#', 0x16, size_t)
> > 
> > in kernels 2.6.0 (and 2.4.23?)
> > 
> > Does anyone know of a workaround to make this change compatible between
> > the two iterations, or if at all?
> 
> #undef _IOW then include either the 2.4.x definition of _IOW and
> the 2.4.x definition of VIDEO1394_TALK_QUEUE_BUFFER, or include
> the 2.6.x definition of _IOW and the 2.6.x definition of
> VIDEO1394_TALK_QUEUE_BUFFER.

This does not work. As I dig into this deeper and understand the
problem, I understand now the macros compute a numeric identifier for
the ioctl call. So, basically, the numeric id has changed between
versions and I am screwed as far as compatibility is concered unless I
make the user supply a version or use uname. Oh well, dv1394 typically
works better for this task than video1394 does anyway.






