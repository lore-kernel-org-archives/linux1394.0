Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus>
	<m3k7k3d1fk.fsf@localhost.localdomain>
	<20021027164434.B19576@morpheus>
	<m31y6bv8nt.fsf@localhost.localdomain>
	<20021027172005.A19727@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021027172005.A19727@morpheus>
Message-ID: <m3of9e8yin.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:51:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Dan Maas <dmaas@maasdigital.com> writes:

> * Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> > > MPEG-2 TS streams need the entire cycle number mod 8000 for
> > > timestamps... (though maybe they just use the low-order bits, I'm not
> > > sure)
> > 
> > Okay, but I guess this is not the CIP header then?
> 
> Right, MPEG-2 TS streams do not use the timestamp field in the CIP
> header. Instead, the timestamps are part of each MPEG-2 TS packet.
> (see IEC 61883-4)
> 
> > Great, this scheme works quite nicely in amdtp.c
> 
> Good... BTW I have to commend your work on amdtp. The packetization
> code, eg struct fraction, is really nice. This will be very useful for
> libiec61883 =)

Thanks, I did put some effort into getting clean and self-explanatory,
and I'm quite happy with how it came out.  I think it would be cool if
we could reuse it as the core packetization algorithm in libiec61883.

Kristian




