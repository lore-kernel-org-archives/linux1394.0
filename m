Subject: Re: [PATCH 06/11] firewire: cdev: add ioctls for manual iso
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1231643968.3538.59.camel@localhost.localdomain>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.f364570373ba8da5@s5r6.in-berlin.de>
	<1231643968.3538.59.camel@localhost.localdomain>
Date: Sat, 10 Jan 2009 22:54:45 -0800
Message-Id: <1231656885.3538.67.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2009-01-10 at 19:19 -0800, David Moore wrote:
> One problem is that when you do ALLOCATE_ONCE or DEALLOCATE_ONCE your
> request is not assigned a handle.  Thus, it is difficult to match up
> your request with the event that signals completion.  I think it would
> be good to allocate a handle, at least until the allocation is complete,
> and then release the handle.  Same with DEALLOCATE_ONCE -- assign a
> handle to the deallocation, and then release it after the event is
> generated.  What do you think?
> 

Actually, I'm being silly.  The closure is a better way to match up
request to completion.  A handle might get reused in rapid succession
anyway so we can't rely on it for doing the match.

> > +		ret = schedule_iso_resource(r) ? 0 : -ENOMEM;
> 
> I think the polarity of the conditional in the line above is backwards.

Nevermind, you had it right the first time.

-David




