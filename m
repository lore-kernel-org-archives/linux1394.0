From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: what about mlock()ing ?
Message-ID: <20030702134131.A31034@morpheus>
References: <569.1057127881@www34.gmx.net>
Mime-Version: 1.0
In-Reply-To: <569.1057127881@www34.gmx.net>; from a.neundorf-work@gmx.net on Wed, Jul 02, 2003 at 08:38:01AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  2 10:42:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

* a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote:
> in my application I experience some dropped packets (iso receiving)
> from time to time. This is caused by swapping activities. It would
> probably improve the situation if the used memory areas
> (hande->iso_status.config.data_buf_size) would be mlock()ed.

The iso DMA buffer is already locked into memory by the ieee1394
driver. There is no need to mlock() it.

You may want to mlock() the *other* memory mapped by your program.

I will respond to your latest post about rawiso in a little while -
I'm extremely busy at the moment. (I now think it may be best to use
packet-per-buffer mode all the time, except for multi-channel
reception - packet-per-buffer is the best way to guarantee that all
packets are received by the application)

Regards,
Dan




