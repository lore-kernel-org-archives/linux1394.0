From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030228211557.A28234@morpheus>
References: <20030228211110.A29918@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030228211110.A29918@morpheus>; from dmaas@maasdigital.com on Fri, Feb 28, 2003 at 09:11:10PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 18:17:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>
Cc: Travis Griggs <tgriggs@keyww.com>

* Dan Maas (dmaas@maasdigital.com) wrote:
> Oh and one more thing - we should probably do an official libraw
> release (maybe 1.0?) around the time the next 2.4.x kernel comes
> out. This will be necessary because the new ioctls break compatibility
> with existing releases of libraw!

Err, duh - except for rawiso, libraw doesn't *use* any ioctls. So we
don't need to worry about this.

However, I'm pretty sure raw1394 is still going to need some
special-case code for those 32-on-64 arches.

Regards,
Dan



