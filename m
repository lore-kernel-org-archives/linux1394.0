Date: Sun, 9 Jun 2013 19:03:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: introduce fw_driver.probe and .remove methods
Message-ID: <20130609190357.399faea8@stein>
In-Reply-To: <51AC14B4.4050003@sakamocchi.jp>
References: <51A20AEE.7060201@sakamocchi.jp> <20130526233513.1a95d0d5@stein>
	<20130526225757.GA32606@kroah.com> <51A742A1.8010108@sakamocchi.jp>
	<20130603002749.4fdc36a5@stein> <20130602223843.GA7194@kroah.com>
	<20130603013502.4df9bc6b@stein> <51AC14B4.4050003@sakamocchi.jp>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I pushed the branch "fw_driver-api-transition" out to linux1394.git at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git fw_driver-api-transition

This branch originates from v3.10-rc5 and contains only the single patch
"firewire: introduce fw_driver.probe and .remove methods".

If you pull this branch, you _can_ move your drivers to the new methods.

Furthermore, the "master" and "for-next" branches at linux1394.git are
now based on "fw_driver-api-transition" and contain patch "firewire:
remove support of fw_driver.driver.probe and .remove methods".

This means that starting from tomorrow, any FireWire driver which goes into
linux-next _must_ implement the new methods.
-- 
Stefan Richter
-=====-===-= -==- -=--=
http://arcgraph.de/sr/



