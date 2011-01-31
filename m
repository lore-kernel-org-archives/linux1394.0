Date: Mon, 31 Jan 2011 16:19:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
	small number
Message-ID: <20110131161946.774c8807@stein>
In-Reply-To: <4D4695FA.6080401@ladisch.de>
References: <4D4695FA.6080401@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 31 Clemens Ladisch wrote:
> There are applications that do not allocate channel numbers from
> the IRM but just take a number that they hope is free.  One example
> is the firedtv driver.

While firedtv is an example of the behavior, it isn't an exemplary
justification for this change (being a GPL driver and in the mainline, and
me having the plan to add channel allocation any day now).
-- 
Stefan Richter
-=====-==-== ---= =====
http://arcgraph.de/sr/



