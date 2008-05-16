Date: Fri, 16 May 2008 14:23:18 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] try #2: prevent userspace from accessing shut down devices
Message-ID: <20080516182318.GA27282@redhat.com>
References: <20080516151523.GA25026@redhat.com>
	<482DCF65.6060503@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <482DCF65.6060503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, May 16, 2008 at 08:16:05PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> >Now with -ENODEV, a reference put, and blank lines!
> >
> >Signed-off-by: Jay Fenlason <fenlason@redhat.com>
> >
> > fw-cdev.c |   14 ++++++++++++++
> > 1 file changed, 14 insertions(+)
> 
> Thanks.  I stole some sentences from your first post and put them into 
> the changelog and committed it to linux1394-2.6.git:
> >>>
> If userspace ignores the POLLERR bit from poll(), and only attempts to
> read() the device when POLLIN is set, it can still make ioctl() calls on
> a device that has been removed from the system.  The node_id and
> generation returned by GET_INFO will be outdated, but INITIATE_BUS_RESET
> would still cause a bus reset, and GET_CYCLE_TIMER will return data.
> 
> We now immediately fail open, ioctl, compat_ioctl, and mmap against
> shutdown devices.
> <<<
> 
> OK?  I would send it upstream during next week or so.

Sure.  That sounds fine.

Do you want to mention that if the application with the open
descriptor can guess the correct generation it can send requests to
the wrong device, and get responses from it?  That's the most
dangerous aspect of this bug, to my mind.

			-- JF



