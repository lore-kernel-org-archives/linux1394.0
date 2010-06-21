Message-ID: <20100621002803.8597.qmail@stuge.se>
Date: Mon, 21 Jun 2010 02:28:03 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: libraw1394 and kernel header files (was [PATCH libraw1394 3/4]
	Fix FCP and ARM source node ID on new firewire backend.)
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
	<tkrat.36a6d832c9b47414@s5r6.in-berlin.de>
	<tkrat.9258e574ea55778b@s5r6.in-berlin.de>
	<tkrat.9d6397634f2ffc70@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.9d6397634f2ffc70@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Also, and more importantly, people who update libraw1394 from source but
> have old kernel headers installed and are not aware of libraw1394's
> --with-fw-dir=<dir> configure switch will miss the feature updates.
> 
> Should we do it like libdc1394 (and like libraw1394's raw1394 backend)
> and bundle the kernel headers in the libraw1394 source repository and
> tarballs?

That seems odd considering other cases, e.g. libc, where the headers
do need to be updated to get the new functionality.

I think it's fine to require real kernel headers.


Nice work on this patch series!


//Peter



