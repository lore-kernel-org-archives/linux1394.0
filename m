From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: dvgrab stops working after some time.
Message-ID: <20030118110627.A24526@morpheus>
References: <1042632832.1611.17.camel@x30> <1042769712.779.33.camel@kino.dennedy.org> <1042793958.1239.11.camel@x30> <20030117042125.A21624@morpheus> <1042795904.1242.19.camel@x30> <1042824961.778.63.camel@kino.dennedy.org> <20030117204516.A22647@morpheus> <1042903173.779.126.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1042903173.779.126.camel@kino.dennedy.org>; from dan@dennedy.org on Sat, Jan 18, 2003 at 10:19:33AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 18 08:07:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> I need to revisit the rawiso API and DV I/O to see if I can get it
> working again. I guess one problem I have is that I am not yet
> running kernel 2.5 and working out of linux1394 trunk.

The trunk still works on 2.4. I think dv1394 won't compile due to a
minor devfs change but everything else works. I'm not touching 2.5
either at this point :)

> You have noticed that there is a repository for libiec61883. But
> alas, it is empty right now.

Should I start putting some code there? And would you mind if I used
plain C with a single-threaded non-blocking model rather than C++ and
pthreads?

There is also the issue of isochronous resource management,
a.k.a. being a good bus citizen. I don't know the first thing about
the bandwidth allocation protocol... If it turns out to be simple we
could do it in-kernel, otherwise we might need a user-space library or
daemon.

Regards,
Dan



