Message-ID: <442AD3FA.7040301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO receive drops first packet
References: <20060327185648.U72605@chenjesu.americas.sgi.com> <20060327193622.R72605@chenjesu.americas.sgi.com> <20060327195459.E72605@chenjesu.americas.sgi.com>
In-Reply-To: <20060327195459.E72605@chenjesu.americas.sgi.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 29 10:40:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brent Casavant <bcasavan@sgi.com>
Cc: linux1394-devel@lists.sourceforge.net

Brent Casavant wrote:
> What I failed to recognize is that the OHCI driver (can't speak to
> others) uses the sync flag as a context matching value.  I had assumed
> that it was passed through opaquely by the software stack, which it is
> not.

Well, the sy bitfield in the iso packet header _is_ application 
specific. OHCI controllers have hardware support for sy field matching. 
See the OHCI spec section 10.3.3. I don't know how (and how flexible) 
this feature can be exploited through the Linux software stack. I never 
familiarized myself with isochronous application programming, so take my 
comment with a grain of salt.

> Compound that with setting sync=0 in my call raw1394_iso_recv_start(),
> not having seen any documentation to the contrary, and it produced
> exactly the behavior I described.
> 
> Are patches to the documentation accepted?

Definitely.

> I've learned a few hard-won
> lessons the past few days (such as the above), and I'd like to contribute
> some updates that should help clarify various points.

-- 
Stefan Richter
-=====-=-==- --== ===-=
http://arcgraph.de/sr/



