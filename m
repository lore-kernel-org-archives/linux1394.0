Message-ID: <3DBBF106.7000004@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <20021026192009.A16969@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 05:59:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> One more issue to discuss - should the raw1394_iso API contact the IRM
> and perform bandwidth/channel allocation automatically? Or should this
> be dealt with at a higher level?

That definitely must be done by higher layers. Raw1394 may not do that 
automatically.
Please keep in mind, that the device, that performs isochronous 
transmission, is usually different to the device that has to allocate 
the resources (at least for IEC61883 compliant transmission).

Manfred




