From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ieee1394.o module exports
Message-ID: <20021028210526.A22381@morpheus>
References: <20021028203645.A22315@morpheus> <20021029020231.GL1521@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021029020231.GL1521@phunnypharm.org>; from bcollins@debian.org on Mon, Oct 28, 2002 at 09:02:32PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 18:06:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Thanks, got it.

Dan

* Ben Collins (bcollins@debian.org) wrote:
> On Mon, Oct 28, 2002 at 08:36:45PM -0500, Dan Maas wrote:
> > Is there any particular reason all exported symbols in ieee1394.o are
> > listed in ieee1394_core.c rather than the individual .c files?
> > Just noticed this as I started merging...
> 
> Yeah, because you can't #include module.h in more than one source file
> that will be in a single module. So if you #include module.h in
> ieee1394_transactions.c and ieee1394_core.c and nodemgr.c, then try to
> link ieee1394.o, it will fail with duplicated symbols (statics from
> module.h).
> 
> Sucks, but that's why I took the time to redo the export list, so we
> know where things come from.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/



