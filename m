Message-Id: <200402270120.i1R1KXHt024578@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394a acknowledge codes
In-Reply-To: <403E6AA7.3060002@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 17:33:05 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

On 26 Feb, Mark Knecht wrote:
> I will add that it is not a requirement that hardware (Links in this
> case) support ACK_BUSY_AB protocols.

Indeed.

Though I am still puzzled what portions of the outbound/inbound/
single-phase/dual-phase protocols are mandatory and what are purely
optional according to 1394/1394a. Maybe I need a weekend off to
understand the wording. %-/

> Also, the idea (as I remember it) was to guarantee that the 
> next time the Async transaction was retried it would be guaranteed to 
> get through.

Or perhaps not actually *the* next time but one of the next times
as soon as resources come back.

> if the packet isn't accepted, for whatever reason, and you receive an 
> ACK_BUSY_A or ACK_BUSY_B back, then you should resend the packet during 
> the next BUS A cycle (and I don't remember how the hardware figures that 
> out...)

A 'B' cycle ends (and an 'A' cycle begins) when all retry_B
transactions were completed successfully or when four fairness
intervals passed. And vice versa with single-phase retry mixed
in. I.e. it is by far not a fixed amount of time. But I realize
now that this all cannot easily be done in software since the
software had to be well aware of hardware states. I was confused
at first because the single and dual phase retries are associated
with the transaction layer which I thought would always be
completely software.

> I'm sure this all makes sense in specific contexts, but most likely ones 
> I don't work in.

Looks like it was intended as a way to push a certain amount of
retry policy into silicon in hope to disburden upper layers.
-- 
Stefan Richter
-=====-=-=-- --=- ==-==
http://arcgraph.de/sr/




