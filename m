From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021027172005.A19727@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus> <m3k7k3d1fk.fsf@localhost.localdomain> <20021027164434.B19576@morpheus> <m31y6bv8nt.fsf@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <m31y6bv8nt.fsf@localhost.localdomain>; from hogsberg@users.sourceforge.net on Sun, Oct 27, 2002 at 11:06:30PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 14:21:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

* Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> > MPEG-2 TS streams need the entire cycle number mod 8000 for
> > timestamps... (though maybe they just use the low-order bits, I'm not
> > sure)
> 
> Okay, but I guess this is not the CIP header then?

Right, MPEG-2 TS streams do not use the timestamp field in the CIP
header. Instead, the timestamps are part of each MPEG-2 TS packet.
(see IEC 61883-4)

> Great, this scheme works quite nicely in amdtp.c

Good... BTW I have to commend your work on amdtp. The packetization
code, eg struct fraction, is really nice. This will be very useful for
libiec61883 =)

Regards,
Dan



