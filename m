From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: dvgrab stops working after some time.
Message-ID: <20030117204516.A22647@morpheus>
References: <1042632832.1611.17.camel@x30> <1042769712.779.33.camel@kino.dennedy.org> <1042793958.1239.11.camel@x30> <20030117042125.A21624@morpheus> <1042795904.1242.19.camel@x30> <1042824961.778.63.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1042824961.778.63.camel@kino.dennedy.org>; from dan@dennedy.org on Fri, Jan 17, 2003 at 12:36:01PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 17:46:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: q@nupi.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> In the recent subversion revisions (applied to linux-2.4 branch
> about a week ago), dv1394 should work fine.

OK that's good to know :).

How are things going in DDR/iec61883 land? I see some stuff in the DDR
repository on SVN, including what looks like generic DV/MPEG support
(nice!). Does this use the new rawiso API? What do you think the next
step should be? I would like to get my versions of dv1394in/dv1394out
released, which use the new API. That should be the standard way to
handle DV going forward. (perhaps with the protocol handling broken
out into a generic iec61883 library so that editing apps can re-use
it)...

Regards,
Dan




