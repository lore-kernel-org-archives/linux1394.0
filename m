Date: Wed, 29 May 2013 20:09:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: How to get driver_data of struct ieee1394_device_id in kernel
	driver module?
Message-ID: <20130529200937.362c69d4@stein>
In-Reply-To: <20130526225757.GA32606@kroah.com>
References: <51A20AEE.7060201@sakamocchi.jp> <20130526233513.1a95d0d5@stein>
	<20130526225757.GA32606@kroah.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On May 27 Greg Kroah-Hartman wrote:
> Why not pass it in the probe() function, like USB and PCI does?  That
> way, if the driver wants to save it for that device, it can.

I will try that, probably at the weekend.
-- 
Stefan Richter
-=====-===-= -=-= ===-=
http://arcgraph.de/sr/



