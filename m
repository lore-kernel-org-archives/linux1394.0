From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 compatibility with ieee1394 brach linux-2.4
Message-ID: <20021231092426.A22281@morpheus>
References: <20021230175511.45855.qmail@web13707.mail.yahoo.com> <1041303705.2181.167.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1041303705.2181.167.camel@kino.dennedy.org>; from dan@dennedy.org on Mon, Dec 30, 2002 at 10:01:46PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 31 06:25:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

* Dan Dennedy (dan@dennedy.org) wrote:
> If there comes a need for these features in 2.4, or if there is
> significant delay in the kernel 2.6 release, then we can branch and
> merge changes (albeit many manual cleanups may be required at this
> point) as needed.

Actually the ieee1394 trunk works (almost) out-of-the-box for me on
2.4. The only incompatibility I've noticed is the new devfs code in
dv1394...

Dan



