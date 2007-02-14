From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
Date: Tue, 13 Feb 2007 21:54:42 -0800
References: <45BA5CFD.6070900@joow.be>
	<tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>
	<45CF28B2.1040300@joow.be>
In-Reply-To: <45CF28B2.1040300@joow.be>
MIME-Version: 1.0
Message-Id: <200702132154.43180.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sunday 11 February 2007 06:31, Pieter Palmers wrote:
> Stefan Richter wrote:
> > Here is a proposed change to the libraw1394 part:
> >
> > int raw1394_read_cycle_timer(raw1394handle_t handle,
> >                              u_int32_t *cycle_timer, u_int64_t
> > *local_time);
> >
> > That way we don't need an extra struct raw1394_cycle_timer for
> > application programmers. If that is acceptable, I would rename the
> > kernel's _raw1394_cycle_timer to raw1394_cycle_timer.
>
> That's ok for me.
>
> Pieter
>
> > The patches were also uploaded to
> > http://bugzilla.kernel.org/show_bug.cgi?id=7773

The libraw1394 patch has been applied to subversion. I did not increment the 
kernel raw1394 protocol version. I did appropriately set libtool versions.



