From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Firewire Over Ethernet
Message-ID: <NDBBLGIKBJENLAMOLFHGOEHCCKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <Pine.LNX.4.53.0307031017120.1391@nemesis.cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 08:25:35 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

>
> Why is the speed a max of 100Mbps over cat5?  Why wouldn't it be 1Gbps
> like gigabit ethernet?
>
> -- Andrew
>

1394b specified CAT5 operation only up to 100Mb/S, and then directed
implemeters to use POF or glass fiber for 200Mb-1.6Gb/S operation.

A few of use in the committee saw this as quite limiting from a business
perspective, but please remember that the last 1394b committee meeting too
place in 1999, TTBOMK. GigaBit had not really emerged at that point. There
is work to go beyond this today, both in the specs (newer) and by private
companies making proprietary solutions.

Cheers,
Mark





