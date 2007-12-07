Message-ID: <47590440.9070805@mpifr-bonn.mpg.de>
Date: Fri, 07 Dec 2007 09:28:48 +0100
From: eddy nussbaum <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Re: bandwidth (de-)allocation in driver ?
References: <20071206112820.GA15057@ingate.macqel>	<1196960109.28500.18.camel@pisces.mit.edu>
	<475841BB.3040201@s5r6.in-berlin.de>
In-Reply-To: <475841BB.3040201@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter schrieb:
> David Moore wrote:
>> On Thu, 2007-12-06 at 12:28 +0100, Philippe De Muyter wrote:
>>> I would like to know if the Juju driver is aware of the bandwidth allocation
>>> for e.g. dc1394 cameras, so that for processes that for any reason would not
>>> release the bandwidth they allocated, the driver could do that himself,
>>> juste like Linux does for everything else : memory, sockets, file
>>> descriptors etc. are freed when a process dies.
> 
> There is a small difference:  There is nowhere a rule that the same
> process which allocated an isochronous resource is also the one which
> will/ has to de-allocate it.  But it is of course by far the most common
> case and could therefore be supported by a dedicated API.
> 

Sometimes the difference is not small at all.
The isochronous recources a process allocates are not necessarily
for it's own (like in my application). A process can allocate
resources for an other system on the bus. If the process then
dies or exits, the allocated recourses need to be left untouched.
Please respect this when thinking about automatic de-allocation.

eddy

-- 
Edmund Nussbaum
Max-Planck-Institut fuer Radioastronomie



