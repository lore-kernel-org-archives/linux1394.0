Message-ID: <46D5A275.90609@s5r6.in-berlin.de>
Date: Wed, 29 Aug 2007 18:44:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-ohci: failure paths in bus_reset_tasklet
References: <46C6F109.50501@s5r6.in-berlin.de>
	<59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>
In-Reply-To: <59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 8/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>   - If a selfID packet is invalid (2nd quadlet is not the inverse of the
>>     first quadlet), /no/ error handling is done --- bus_reset_tasklet
>>     proceeds happily.  Shouldn't we reject wrong selfIDs?
> 
> Hm, yes, maybe we should.  I guess if we receive wrong selfIDs a new
> bus reset isn't necessarily in progress, and we may have to schedule
> one ourselves.  If we do, we need to make sure we don't loop, so we
> should use the same technique  as the bus manager: max 5 resets for a
> given topology.  If a device is plugged in or out, we reset the
> counter.

Sounds like fw_core_handle_bus_reset(), including update_tree(), should
be extended to watch out for and take care of corrupt selfIDs.
-- 
Stefan Richter
-=====-=-=== =--- ===-=
http://arcgraph.de/sr/



