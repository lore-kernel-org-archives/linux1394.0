Message-ID: <4A75B5C9.1000101@s5r6.in-berlin.de>
Date: Sun, 02 Aug 2009 17:50:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <200908021540.n72Feol7015306@mercury.physics.adelaide.edu.au>
In-Reply-To: <200908021540.n72Feol7015306@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> Hi Olivier
> 
>> I was running raw1394 + ieee1394 + ohci1394 but ffado was
>> compiled against libraw 2.0. That's a reason for the SPLIT_TIMEOUT set
>> failure. Now this is ok with libraw 1.3.
> 
> That's a little curious.  I was under the impression that libraw1394 2.x
> behaved the same as version 1.x when running on top of the old kernel stack.
> My understanding was that libraw1394 2.x simply added the capability to use
> the new kernel stack if it were available.  In fact, I'm running libraw1394
> 2.0.2 on my FFADO development system with the old firewire stack with no
> obvious problems.  I haven't noticed any SPLIT_TIMEOUT errors but then again
> I haven't been actively looking for them either.

Yes, this is supposed to work with libraw1394 2.x too without change in 
any applications or higher-level libraries, FFADO included.  Except for 
the need to re-link due to the .so version bump.  (The major version 
number was incremented because some old-style isochronous API elements 
were removed in 2.0.  FFADO doesn't use those.)

There was a number of bug fixes in the subsequent 2.0.x releases, but 
the notable ones were all in the new juju backend.  I.e. the raw1394 
backend remained basically unchanged from 1.3 to 2.0/ 2.0.x.
-- 
Stefan Richter
-=====-==--= =--- ---=-
http://arcgraph.de/sr/



