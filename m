Subject: Re: dvgrab stops working after some time.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030117204516.A22647@morpheus>
References: <1042632832.1611.17.camel@x30>
	 <1042769712.779.33.camel@kino.dennedy.org> <1042793958.1239.11.camel@x30>
	 <20030117042125.A21624@morpheus> <1042795904.1242.19.camel@x30>
	 <1042824961.778.63.camel@kino.dennedy.org> <20030117204516.A22647@morpheus>
Message-Id: <1042903173.779.126.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 18 07:31:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-01-17 at 20:45, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > In the recent subversion revisions (applied to linux-2.4 branch
> > about a week ago), dv1394 should work fine.
> 
> OK that's good to know :).
> 
Yes, it is, especially because it was broken in kernel 2.4.20 and in
that branch for so long!

> How are things going in DDR/iec61883 land? I see some stuff in the DDR
> repository on SVN, including what looks like generic DV/MPEG support
> (nice!). Does this use the new rawiso API?

When I worked on it, I could not get DV working with rawiso (remember?).
So, it uses dv1394 for DV, but it uses rawiso for MPEG2-TS. This latter
has worked with my HDTV settop box, and I was able to record from a
WinXP machine running DVHSTool, but the WinXP and DVHSTool was unable to
record from ddr1394. Since then, I have become unenchanted with HDTV and
related stuff due to equipment failures.

> What do you think the next step should be?

I need to revisit the rawiso API and DV I/O to see if I can get it
working again. I guess one problem I have is that I am not yet running
kernel 2.5 and working out of linux1394 trunk. I was going to make the
jump to 2.5 soon, but my paying project has had priority and recent
posts here re 2.5 and ieee1394 scared me away. I am willing to try to
help with 2.5 once I am ready to make the leap. Since we just delivered
our first beta of the project (http://sf.net/projects/dv1394d/) and are
going into a ligher QA and support phase, I am more ready.

The next step for ddr1394 is to reorganize by moving some things into
libiec61883 and merging efforts with dv1394d. They really complement
each other. Once done, it should be a video server, disk recorder, with
AV/C, TCP/IP, or RS422 for control and feedback. There will also be
effort down the road to make this independent of 1394 and support SDI as
well.

> I would like to get my versions of dv1394in/dv1394out
> released, which use the new API. That should be the standard way to
> handle DV going forward. (perhaps with the protocol handling broken
> out into a generic iec61883 library so that editing apps can re-use
> it)...

You have noticed that there is a repository for libiec61883. But alas,
it is empty right now.

> Regards,
> Dan




