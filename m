Message-ID: <20080614150153.6186.qmail@stuge.se>
Date: Sat, 14 Jun 2008 17:01:53 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH 2/2] ieee1394: Kconfig menu touch-up
References: <tkrat.e8d86d7d304b0005@s5r6.in-berlin.de>
	<tkrat.57b015762839f264@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.57b015762839f264@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jun 14, 2008 at 02:25:36PM +0200, Stefan Richter wrote:
>   -------------------- IEEE 1394 (FireWire) support --------------------
>   *** Enable only one of the two stacks, unless you know what you are doing ***
>   New FireWire stack, EXPERIMENTAL
>     OHCI-1394 controllers
>     Storage devices (SBP-2 protocol)
>   Old FireWire stack
..
>     raw1394 userspace interface

Should there be mention that libraw1394 always works with juju?


//Peter



