Message-ID: <51AC4308.2030200@ladisch.de>
Date: Mon, 03 Jun 2013 09:17:28 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: introduce fw_driver.probe and .remove methods
References: <51A20AEE.7060201@sakamocchi.jp> <20130526233513.1a95d0d5@stein>
	<20130526225757.GA32606@kroah.com> <51A742A1.8010108@sakamocchi.jp>
	<20130603002749.4fdc36a5@stein>
In-Reply-To: <20130603002749.4fdc36a5@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> FireWire upper layer drivers are converted from generic
>     struct driver.probe() and .remove()
> to bus-specific
>     struct fw_driver.probe() and .remove().

Acked-by: Clemens Ladisch <clemens@ladisch.de>
for these:
>  sound/firewire/isight.c             |   44 ++++++------
>  sound/firewire/scs1x.c              |   39 +++++-----
>  sound/firewire/speakers.c           |  106 +++++++++++-----------------

> Although all in-tree drivers are being converted to the new methods,
> support for the old methods is left in place for the time being, aiming
> to avoid conflicts if/when new drivers are being merged into the
> mainline via other trees.

AFAICS it's unlikely that any of the new sound drivers will be merged soon
enough for this to matter.


Regards,
Clemens



