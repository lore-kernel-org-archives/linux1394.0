From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226200739.B23153@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>; from Mathias.Sundman@sungard.se on Thu, Feb 27, 2003 at 01:54:40AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 17:08:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Mark Knecht <mknecht@controlnet.com>, Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Or, I have to figure out how to get those timestamps right. If I
> would make an attempt at using the cycle_offset value, where do I
> get it from? Would you, Dan, have to change the rawiso API to
> make it availible in the xmit handler, or could I bypass libraw
> and get it from elsewhere (just for testing)?

I don't think I could give you a meaningful value. rawiso knows
exactly what cycle number a packet will be transmitted on, but it
can't predict what the cycle offset will be!

I don't think you want to base the cycle offset on the actual 1394
register. I believe it is more accurate to think of the cycle offset
as a fraction of the cycle number (think fixed-point math). 

So if your new timestamp algorithm says the correct (floating-point)
cycle is 123.456, then you can set the cycle number to 123 and the
cycle offset to 0.456 * 3072.

Anyway, if you want to try, raw1394 has an API to get the current
CYCLE_COUNT register, including all fields. (keep in mind you will
need to advance the cycle number by the number of packets in rawiso's
transmission buffer).

Regards,
Dan



