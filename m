Message-ID: <48F8EACC.2060803@joow.be>
Date: Fri, 17 Oct 2008 21:43:08 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
In-Reply-To: <1224264622.1465.45.camel@dcm.evryx.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Stefan and list,
> 
> The recent conversation with Pieter has crystallized some of my opinions
> about the future of iso streaming in Juju.  Here is what I propose:
> 
> 1. packet-per-buffer becomes the default iso receive mode for all
> created receive contexts.
> 
> 2. A dual-buffer receive context can be explicitly created by calling
> the create_iso_context ioctl with a type of
> FW_CDEV_ISO_CONTEXT_RECEIVE_DUAL_BUFFER.  In the case that hardware does
> not support dual-buffer, this ioctl will fail.
> 
> 3. The rest of the iso API remains basically unchanged.
> 
> Rationale is as follows:
> 
> libdc1394 and libraw1394 are currently implemented in such a way so that
> they work regardless of whether the underlying juju implementation is
> using dual-buffer or packet-per-buffer.  However, this is somewhat silly
> since both only need packet-per-buffer support, which is available on
> all cards.  We might as well just change the default to
> packet-per-buffer.  The libraries will not require any changes.
> 
> packet-per-buffer is _much_ easier to document and understand.  Thus,
> anyone coding directly to juju should be encouraged to use
> packet-per-buffer.
> 
> dual-buffer puts a complex set of constraints on the application.
> Because of this:  It is very difficult to document properly and it is
> basically impossible to create a packet-per-buffer emulation layer for
> dual-buffer, even if we spend a lot of CPU to do it.  By relegating
> dual-buffer to an explicit option, we eliminate a lot of fallback code
> from the kernel, and we allow applications to program directly to the
> hardware when they desire it.  For example, we want FFADO to be able to
> use dual-buffer without having to worry if there is some underlying
> emulation that screws up the interrupt timing.  The only drawback is
> that if FFADO wants to work on ohci 1.0 cards, it needs a fallback path
> in the application layer.  However, I consider it better for such a
> fallback path to be in the application rather than in the kernel, where
> hidden limitations might be imposed on applications.
> 
> If this sounds amenable to folks, I will start working on some patches.

I definitely prefer a situation where I have control over things over 
one that creates hidden constraints. IOW I think this is a good idea. I 
think we'll start with a packet-per-buffer port first since this is 
conceptually easier. Afterwards we'll improve efficiency by using 
dual-buffer mode. I think we'll be one of the few users of dualbuffer mode.

Greets,

Pieter



