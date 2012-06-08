Message-ID: <4FD20F64.6000804@ladisch.de>
Date: Fri, 08 Jun 2012 16:42:44 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Firewire cameras "disappear" on log out?
References: <loom.20120608T160333-743@post.gmane.org>
In-Reply-To: <loom.20120608T160333-743@post.gmane.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bram Bouwens <bram@bouwens.org>
Cc: linux1394-devel@lists.sourceforge.net

Bram Bouwens wrote:
> We have set up an experimental situation with 2 firewire cameras on a Linux box.
> They do work, both with coriander and our measurement program. But when the
> user is logged out from the (X) console, they disappear, i.e. the /dev/fw1 and 2
> are no longer there. Also firecontrol only sees 1 node on the bus.

It's possible that some 'smart' tool determines that you no longer need these
devices and powers them down.

I have no clue which tool this could be.  Are you using udev? systemd? Which
desktop environment?


Regards,
Clemens



