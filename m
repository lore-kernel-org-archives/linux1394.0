From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
Message-ID: <20030228194129.A28405@morpheus>
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus> <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org> <3E5F98E5.2040303@keyww.com> <1046470590.2042.11.camel@kino.dennedy.org> <20030228183007.A28169@morpheus> <1046478879.2043.17.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046478879.2043.17.camel@kino.dennedy.org>; from dan@dennedy.org on Fri, Feb 28, 2003 at 07:34:41PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 16:42:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Actually, I was referring to the current, stable released version of
> libraw1394. It works fine on linux-2.4 branch.

And so does the SVN trunk libraw1394. (except rawiso)

> Does the legacy raw1394 iso receive API work with libraw1394 svn on
> linux-2.4 branch?

Yes, the legacy iso API is still there. At one point I had re-written
libraw to use rawiso everywhere instead of the legacy API, but Manfred
asked me to back out the change since he uses PCILynx controllers, for
which rawiso is not implemented yet.

Regards,
Dan



