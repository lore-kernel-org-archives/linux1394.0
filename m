From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030220174546.A4770@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus> <1045611851.3828.222.camel@stevek> <20030218213357.A19258@morpheus> <1045678213.3828.242.camel@stevek> <m3d6lokn9y.fsf@lugabout.jhcloos.org> <1045726281.7855.108.camel@kino.dennedy.org> <m3smuihfrn.fsf@lugabout.jhcloos.org>
Mime-Version: 1.0
In-Reply-To: <m3smuihfrn.fsf@lugabout.jhcloos.org>; from cloos@jhcloos.com on Thu, Feb 20, 2003 at 03:13:32PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 14:46:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

The raw visible data for 1080i @ 30Hz with 4:2:2 8-bit samples is
almost exactly 1 gigabit/sec. If you want higher quality you could use
10-bit samples and get 1.25 gigabit/sec. (HD-SDI is ~1.5 gigabit/sec,
but that includes all of the non-visible blanking/sync samples too)

I don't see where the 8 bits of overhead for each sample comes in. If
I wanted to transmit this much data over 1394 I'd just stuff them all
into say 2048-byte packets, that way the overhead would only be a few
percent.

A much more difficult problem is how to get 120MB/sec from disk or RAM
across the PCI bus to a 1394 controller, then onto tape or a monitor...
That's like handling 34 DV streams at once :)

Regards,
Dan



