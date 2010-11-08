Message-ID: <4CD7BC78.1040601@ladisch.de>
Date: Mon, 08 Nov 2010 10:01:44 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> BTW, I tried with four instead of two pages as firewire-ohci's AR buffer
> but it did not improve the situation.

The current algorithm does not support more than one split packet in
a single tasklet execution, so using more than two pages might corrupt
packets.

> With FW800 connections with 4kB sized packets --- e.g. in the
> forensics use case or in case of fw-net with increased MTU --- we
> actually might want a larger AR buffer.

Packets with a 4 KB payload are (with header and trailer) larger than
one page, so the current algorithm cannot handle them.

My AR rewrite should be finished Real Soon Now=E2=84=A2.

When receiving many large packets, my XIO2200A sometimes drops a posted
write unless there are at least five buffer pages; anything less also
reduces throughput.


Regards,
Clemens



