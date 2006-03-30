From: Brent Casavant <bcasavan@sgi.com>
Reply-To: Brent Casavant <bcasavan@sgi.com>
Subject: Re: ISO receive drops first packet
In-Reply-To: <442AD3FA.7040301@s5r6.in-berlin.de>
Message-ID: <20060330110704.G36725@chenjesu.americas.sgi.com>
References: <20060327185648.U72605@chenjesu.americas.sgi.com>
 <20060327193622.R72605@chenjesu.americas.sgi.com>
 <20060327195459.E72605@chenjesu.americas.sgi.com> <442AD3FA.7040301@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 30 09:15:05 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 29 Mar 2006, Stefan Richter wrote:

> Well, the sy bitfield in the iso packet header _is_ application specific. OHCI
> controllers have hardware support for sy field matching. See the OHCI spec
> section 10.3.3. I don't know how (and how flexible) this feature can be
> exploited through the Linux software stack. I never familiarized myself with
> isochronous application programming, so take my comment with a grain of salt.

Ah, thank you.

Section 10.3.3 explained things well enough, though I'm not so sure that
the ohci1394 driver should assume that we want sync field matching to be
performed at the hardware/driver level.  I can see valid arguments either
way.

But if I submit a documentation patch (I do hope to do so), I'll try to
make the situation clear to users.

Thanks again,
Brent

-- 
Brent Casavant                          All music is folk music.  I ain't
bcasavan@sgi.com                        never heard a horse sing a song.
Silicon Graphics, Inc.                    -- Louis Armstrong



