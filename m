From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Linux1394-cvslog] rev 623 - trunk
Message-ID: <20021020165913.A4015@morpheus>
References: <E1839rI-0003q9-00@zachery.phunnypharm.org> <m3lm4ti0bm.fsf@DK300KRH.bang-olufsen.dk> <20021020160401.GF696@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021020160401.GF696@phunnypharm.org>; from bcollins@debian.org on Sun, Oct 20, 2002 at 12:04:01PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 14:00:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

> In fact, I'd wager that we can hide the entire packet struct from
> everything but ieee1394.o, but ohci1394 and pcilynx may prove me
> wrong on that. At the very least, sbp2, dv1394, eth1394, et al,
> should not know what a packet is.

dv1394 and my newer rawiso work do not make use of the hpsb
'packet'. I found that a simple ringbuffer of data is more appropriate
for isochronous transmission than discrete packets.

Regards,
Dan



