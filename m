Subject: Re: Packet per buffer mode
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus>
	<1045611851.3828.222.camel@stevek> <20030218213357.A19258@morpheus>
	<1045678213.3828.242.camel@stevek>
	<m3d6lokn9y.fsf@lugabout.jhcloos.org>
	<1045726281.7855.108.camel@kino.dennedy.org>
	<m3smuihfrn.fsf@lugabout.jhcloos.org> <20030220174546.A4770@morpheus>
From: "James H. Cloos Jr." <cloos@jhcloos.com>
In-Reply-To: <20030220174546.A4770@morpheus>
Message-ID: <m3k7fufr4a.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 15:52:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

>>>>> "Dan" == Dan Maas <dmaas@maasdigital.com> writes:

Dan> I don't see where the 8 bits of overhead for each sample comes in.

I was just guessing that if they did that for audio they may do it for
video as well.  I'd of course prefer otherwise, but I'd have expected
otherwise for audio, too....

Of course, the reason behind such extreme overhead for the audio
standard is probably to minimize the effects of lost packets or to
allow receivers to start in the middle of a stream.  And do so with
very limited hardware.

To do the same for video would suggest one should only require similar
overhead per time, rather than per octet.  But again, I'm not that
optimistic that they got it right.

-JimC




