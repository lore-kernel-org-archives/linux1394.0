From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [libraw1394 PATCH update] cycle timer read extension
	=?iso-8859-1?q?for=09libraw1394?=
Date: Wed, 14 Feb 2007 19:13:30 -0800
References: <45BA5CFD.6070900@joow.be> <200702132154.43180.dan@dennedy.org>
	<45D2B701.7020503@joow.be>
In-Reply-To: <45D2B701.7020503@joow.be>
MIME-Version: 1.0
Message-Id: <200702141913.31144.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tuesday 13 February 2007 23:15, Pieter Palmers wrote:
> Dan Dennedy wrote:
> > On Sunday 11 February 2007 06:31, Pieter Palmers wrote:
> >> Stefan Richter wrote:
> >>> Here is a proposed change to the libraw1394 part:
> >>>
> >>> int raw1394_read_cycle_timer(raw1394handle_t handle,
> >>>                              u_int32_t *cycle_timer, u_int64_t
> >>> *local_time);
> >>>
> >>> That way we don't need an extra struct raw1394_cycle_timer for
> >>> application programmers. If that is acceptable, I would rename the
> >>> kernel's _raw1394_cycle_timer to raw1394_cycle_timer.
> >>
> >> That's ok for me.
> >>
> >> Pieter
> >>
> >>> The patches were also uploaded to
> >>> http://bugzilla.kernel.org/show_bug.cgi?id=7773
> >
> > The libraw1394 patch has been applied to subversion. I did not increment
> > the kernel raw1394 protocol version. I did appropriately set libtool
> > versions.
>
> Dan,
>
> I see these bugzilla comments about changing the API versions, and while
> I understand that there should be a method to figure out what API the
> kernel provides, I don't really understand your comments regarding
> backwards compatibility.
>
> As far as I can understand, nothing changes for older libraries, they
> just don't know about the new ioctl and don't provide the
> read_cycle_timer function. But they should still work fine, no?

The comments refer to a raw1394 version checking that occurs between the lib 
and kernel module when calling raw1394_new_handle(). We can use it, if 
desired, to enforce dependencies between kernel and userspace.

> I would personally opt for a scenario where we don't require everybody
> to upgrade their libraw1394 when installing kernel 2.6.21.

I agree. A missing ioctl just causes this one function to fail with errno 
EINVAL. I think the more drastic raw1394 protocol versioning should be used  
only when a lib upgrade is absolutely necessary.



