Message-ID: <44BE23BA.6010905@s5r6.in-berlin.de>
Date: Wed, 19 Jul 2006 14:21:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2util_node_write_no_wait failed & ext3 with prop. fix
References: <200607190346.FAA22618@faui40p.informatik.uni-erlangen.de>
	<44BE1F22.9010502@s5r6.in-berlin.de>
In-Reply-To: <44BE1F22.9010502@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
(premature reuse of tlabels)
> I suppose the possible effects on data integrity are similar
> to or even lower than that of command abortions.

PS2: That's because of how SBP-2 works. (The final draft of the spec is
openly available at t10.org.) The initiator sends only very tiny
notifications to the target by means of
    I, request <-> T, response
(And that response does not carry information besides that this tiny
request was accepted.)
All the rest of communication (transfer of actual SCSI commands,
transfer of data associated with SCSI commands, and transfer of
completion status of SCSI commands) works the other way around:
    T, request <-> I, response
What is important to the discussion here is that the tlabels of the
first direction of transactions are independent of the tlabels of the
second direction of transactions. The problem that your approach
introduces is only relevant to the first part of communication.
-- 
Stefan Richter
-=====-=-==- -=== =--==
http://arcgraph.de/sr/



