From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGEEAABJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030227144803.A25298@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 12:49:23 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> >
> > And my mLAN stuff also?
>
> Yes of course, AMDTP included.
>
I guess I was thinking that there may be multiple protocols in this area:

AMDTP
mLAN
Linux_Link (or whatever we might call it.)

etc.

They will all likely use some for of 61883 packet format, and hence leverage
the AMDTP work done so far, but potentially different types of connection
management. We just want to be able to add these things as the need arises.

Thanks,
Mark





