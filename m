Message-ID: <4A8073CF.7010602@s5r6.in-berlin.de>
Date: Mon, 10 Aug 2009 21:23:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code
	from	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<4A7CB515.9080802@s5r6.in-berlin.de> <4A8010E7.7060002@cam.ac.uk>
In-Reply-To: <4A8010E7.7060002@cam.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> I have the following in an 8gb box - all seem to be fine under 2.6.30.4
> 
> Happy to test anything specific if it is useful.
> 
> VIA Technologies, Inc. Device 3403

Is this a VT6307?

> Agere Systems Device 5901 (rev 06)

This appears to be the FW643 which was reported as buggy:  If streams 
from /two/ cameras were received, reception would stop prematurely.  I'm 
not sure but I think reception from a single camera was OK for the reporter.

> Texas Instruments TSB82AA2 IEEE-1394b Link Layer Controller (rev 01)
> 
> Also have one of the TI TSB43AB22(A)'s but it's in a machine running the old
> stack for now.

TSB82AA2 should be good, and TSB43AB22(A) needs one of two possible 
workarounds (avoid dual-buffer IR, or take care to place descriptors 
into the low 2 GB of physical address space; we currently do the former, 
but both methods have been confirmed by a Fedora user).  With 
TSB43AB22(A), the failure mode was image corruption in the received stream.
-- 
Stefan Richter
-=====-==--= =--- -=-=-
http://arcgraph.de/sr/



