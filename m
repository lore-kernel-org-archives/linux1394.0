Subject: Re: linux1394.org website updates
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200302010141.h111ewAu012745@hirsch.in-berlin.de>
References: <200302010141.h111ewAu012745@hirsch.in-berlin.de>
Message-Id: <1044067821.1659.194.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 19:03:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Thanks for the feedback esp. on sbp2. I pretty much just took existing
information from the FAQ and modinfo. I'll work on incorporating yours
and everyone else's info.

On Fri, 2003-01-31 at 20:45, Stefan Richter wrote:
> On 30 Jan, Dan Dennedy wrote:

> The SBP-2 driver is supported only as a loadable kernel module.
> (Is this still true?)

I don't know. That was existing info, and I felt it is safer to keep
until further notice. 

> : sbp2_serialize_io
> :     Serialize all I/O coming down from the scsi drivers.
> :     (0 = deserialized, 1 = serialized, default = 0)
>       Turn on serialization for debugging, for some buggy SBP-2
>       devices, or to work around problems in newer sbp2
>       revisions.
> 
> (Is it really a bug in sbp2, e.g. that in 2.4.20? Or do the
> packet pool optimizations in the newer revisions just reveal
> latent bugs in IDE bridges that behaved perfectly well with
> sbp2 in e.g. 2.4.19?)

I have no idea. Perhaps we need a new sbp2 maintainer willing to explore
the issue. Are you feeling adventerous?

> : sbp2_max_sectors
> :     Change max sectors per I/O supported (default = 255)
>       The default value is safe for older SBP-2 bridges. Can be
>       raised with most bridges for a little performance gain.
> 
> (At least I think so; is there actually a performance penalty
> with the default value?)

I have been quite satisfied with the performance of my 1394 drive using
the default. I can stream 2 separate DV clips off the drive
simultaneously to drive dv1394d running on another card.






