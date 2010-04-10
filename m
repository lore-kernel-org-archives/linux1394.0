Date: Sat, 10 Apr 2010 17:02:52 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
In-Reply-To: <4BC064A5.7080009@s5r6.in-berlin.de>
Message-ID: <tkrat.737a212fca8195c5@s5r6.in-berlin.de>
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Clemens,

I finally managed to push the following patches of yours out to
linux1394-2.6.git:

Clemens Ladisch (7):
      firewire: cdev: disallow receive packets without header
      firewire: cdev: require quadlet-aligned headers for transmit packets
      firewire: cdev: iso packet documentation
      firewire: ohci: add a function for reading PHY registers
      firewire: ohci: do not clear PHY interrupt status inadvertently
      firewire: ohci: enable 1394a enhancements
      firewire: ohci: fix up configuration of TI chips

Thanks for these.

Instead of "firewire: cdev: check ioctl command fields" I pushed my
"...fix information leak", i.e. zero-initialize _IOR arguments rather
than check ioctl direction and size.
-- 
Stefan Richter
-=====-==-=- -=-- -=-=-
http://arcgraph.de/sr/




