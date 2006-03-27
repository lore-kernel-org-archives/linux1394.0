From: Brent Casavant <bcasavan@sgi.com>
Reply-To: Brent Casavant <bcasavan@sgi.com>
Subject: Re: ISO receive drops first packet
In-Reply-To: <20060327193622.R72605@chenjesu.americas.sgi.com>
Message-ID: <20060327195459.E72605@chenjesu.americas.sgi.com>
References: <20060327185648.U72605@chenjesu.americas.sgi.com>
 <20060327193622.R72605@chenjesu.americas.sgi.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 27 18:02:14 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

OK, sorry to waste everyone's time.

What I failed to recognize is that the OHCI driver (can't speak to
others) uses the sync flag as a context matching value.  I had assumed
that it was passed through opaquely by the software stack, which it is
not.

Compound that with setting sync=0 in my call raw1394_iso_recv_start(),
not having seen any documentation to the contrary, and it produced
exactly the behavior I described.

Are patches to the documentation accepted?  I've learned a few hard-won
lessons the past few days (such as the above), and I'd like to contribute
some updates that should help clarify various points.

Again, sorry for the noise,
Brent

-- 
Brent Casavant                          All music is folk music.  I ain't
bcasavan@sgi.com                        never heard a horse sing a song.
Silicon Graphics, Inc.                    -- Louis Armstrong



