From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: amdtp freeze issue
Message-ID: <20030324151416.A23616@morpheus>
References: <05B4910E0216D411B14F00508B6A67A904536B65@renexch5.rennes.thmulti.com>
Mime-Version: 1.0
In-Reply-To: <05B4910E0216D411B14F00508B6A67A904536B65@renexch5.rennes.thmulti.com>; from jean-baptiste.henry@thomson.net on Mon, Mar 24, 2003 at 06:26:44PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 12:16:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Henry Jean-Baptiste <jean-baptiste.henry@thomson.net>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

* Henry Jean-Baptiste (jean-baptiste.henry@thomson.net) wrote:
> (500 loops ~ 11s)
> Well the AMDTP device does not like that. After the sleep the loop is done
> some times (but nothing goes on the 1394 bus) and then everything is frozen

I think the break in transmission might be upsetting AMDTP's timestamp
generator. Each isochronous packet includes a timestamp that must
agree with the bus clock. If there is a break in the transmission, you
must either manually stop and re-start transmission on a specific
cycle, or wait until the timestamp corrector kicks in.

Or, perhaps amdtp is not waking up the DMA context properly.

Note that a bus reset (unplugging or plugging in a new device on the
bus) will always cause a break in transmission.

Anyway, I recommend that you try this with the new rawiso API rather
than amdtp. Kristian did a great job with amdtp, but the future of
isochronous applications lies in user space with rawiso. I am
personally much more familiar with rawiso, so if you encounter any
problems I will be able to help you.

To use rawiso you'll need the latest libraw1394 release from our SVN
repository, as well as the latest SVN revision of ieee1394 (both the
2.5.x trunk and 2.4.x branch will work).

In the archives of this mailing list you will find a sample program I
wrote for transmitting DV using rawiso (dvout.c). It can very easily
be adapted to transmit AMDTP. Let me know if you have trouble finding
it.

Regards,
Dan



