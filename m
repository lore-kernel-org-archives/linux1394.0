From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGMEMJBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030226182811.A23007@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 16:22:10 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> I am having trouble understanding why the "cycle offset" field is a
> necessary part of an 1394 bus timestamp.

What if you want presentation time to be a non-multiple of 125uS? I'm not a
DV guy at all, but aren't there multiple standards around the world? (25,
29.97, 30, 60HZ, etc.) I think that 125uS presentation times doesn't give
you exact placement of a new MPEG2-TS does it? You can have NTSC and PAL
devices on the same bus. Right? (Different streams of the same raw data.)

Also, what about uncompressed video?

I'm interested in understanding this more since I do not know much about DV
formats other than an MPEG class I took once.





