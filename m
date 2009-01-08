Date: Thu, 8 Jan 2009 23:34:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: cdev: add ioctls for iso resource management,
	amendment
In-Reply-To: <tkrat.228f8897f8391f98@s5r6.in-berlin.de>
Message-ID: <tkrat.86aa356237223116@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de> 
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
	<496648EC.3060806@s5r6.in-berlin.de>
	<tkrat.228f8897f8391f98@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@acm.org>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Some fixes:
>   - Remove stale documentation.
>   - Fix a != vs. == thinko that got in the way of channel management.
>   - Try bandwidth deallocation even if channel deallocation failed.
> 
> A simplification:
>   - fw_cdev_allocate_iso_resource.channels is now ordered like
>     libdc1394's dc1394_iso_allocate_channel() channels_allowed
>     argument.

I allowed myself to push this out to linux1394-2.6.git, "test" branch,
together with the patches from Jan 05 and Jan 07.  (FW_CDEV_VERSION
increment, iso context stopping.)

Iso resource management works for me now.  I still haven't tried a
mixture of iso resource management ioctls + other ioctls yet.  But at
least the changes to the underpinnings in fw-cdev.c (idr, refcounting)
didn't make any trouble for me with apps like coriander, dvgrab,
firecontrol, gscanbus so far.
-- 
Stefan Richter
-=====-==--= ---= -=---
http://arcgraph.de/sr/




