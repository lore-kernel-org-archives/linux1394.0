Date: Mon, 22 Nov 2010 22:14:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 2.0.6 + linux2.6.36 - Zombie Device problem
Message-ID: <20101122221431.5e6e65cb@stein>
In-Reply-To: <20101122220639.61335f07@stein>
References: <C5029C549AA03148AF1B73C0F27DC86D01A5E6B9@mse2003.vanteonrdc.vanteon.com>
	<20101122220639.61335f07@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 22 Stefan Richter wrote:
> To get to know about device removal, firewire-cdev clients currently
> need to use poll and check for EPOLLHUP in the events.

...or check for errno == ENODEV after ioctl.
-- 
Stefan Richter
-=====-==-=- =-== =-==-
http://arcgraph.de/sr/



