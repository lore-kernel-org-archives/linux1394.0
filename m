Subject: Re: librom1394/libavc1394 for targets
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021014193526.C434642C6B@smtp-relay.omnis.com>
References: <20021014193526.C434642C6B@smtp-relay.omnis.com>
Message-Id: <1034627166.1526.32.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 13:33:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Perry <alanp@snowmoose.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-14 at 15:35, Alan Perry wrote:
> 
> I posted something about this a while back, but I have put a bit more
> work into it and have something a bit more concrete.
> 
> I would like to do an AV/C implementation for target devices.  I looked
> at the existing libavc1394 and it seems oriented to controller devices. 
> I worked on a lot of the 1394 TA A/V specs and I would like to make a
> free implementation available to encourage their use.  (BTW, if anyone
> wants to hire a software engineer who knows the AV/C and related specs,
> I am available.)
> 
> One big problem that I see is the lack of a common config ROM interface
> used across the Linux 1394 work.  How do I implement a device that
> implements both, say, SBP and AV/C, but keep the modules separate. 
> IIRC, the current SBP modules presumes it is the only thing that needs
> config tom entries.  A common config ROM module is probably needed
> (which I could do, but don't really want to).
> 
> The thing that I want to do is implement AV/C unit and subunit target
> modules that could be easily hooked into applications so that set-top
> boxes and small devices running Linux could be easily made to support
> 1394.  I would guess that this work would need to be integrated with the
> current libavc1394 work, but I presume that I need to talk to Dan D. to
> figure out the best way to go about this.

Alan, I tried to respond to your personal email, but it bounced. It
attempted to send to your SourceForge account, tipo158.

One problem is that configROM needs to be manipulated both from a kernel
module and userspace. Ben Collins already started some work on a kernel
interface, but I have not looked at it. I am working on a user space
version for librom1394 that could be used with the low-level read/write
rom functions in libraw1394. These two implementations could co-exist
instead of put a lot of engineering into making a user space interface
for the kernel routines. I can continue to work on the configROM
manipulations if you want to tackle AV/C target stuff.

> So, what should I do next?

I will send you an example program that implements a subunit. So, you
can start commenting on how to make parts of it generic and
callback-based.

> alan perry
> 





