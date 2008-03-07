From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 0/2] firewire: fw-sbp2: set sane transaction retry limits
	=?iso-8859-1?q?for=09all_sbp2?= targets
Date: Fri, 7 Mar 2008 14:20:21 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<47D186C9.5070209@s5r6.in-berlin.de>
In-Reply-To: <47D186C9.5070209@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803071420.22014.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 07 March 2008 01:17:45 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > At the moment, the firewire stack doesn't try to set either a retry_limit
> > or cycle_limit in the BUSY_TIMEOUT register for the single-phase or
> > dual-phase retry protocols, respectively. This is fine with many newer
> > devices that have started to implement SBP-3 compliance, because the
> > SBP-3 spec breaks compliance with the 1394-1995 spec, which SBP-2-only
> > devices (should) be adhering to, which says to set their single-phase
> > protocol retry limit to zero and dual-phase cycle_limit to either 0 (not
> > supported) or 200.
>
> BTW, here is what my devices show as start value in busy_timeout:
>
> OXUF922, OXFW912, OXUF924DSB:		00 00 00 0F

Same as the OXUF924 and OXUF922 I've looked at here.

> OXFW911 (with 128 GB limit):		00 00 00 02

I'll take a look at my own OXFW911 cases this weekend. Somehow, I bought 3 
different cases a few years back, and all three have that bridge...

> INIC2430, PL3507, SYMFW*, TSB42AA9(A):	00 00 00 00

So same as the PL3507 here.

> Apple Mac mini in target mode:		0F 00 00 00

And this is the fun one... Looks like Apple has this byte-swapped on x86. I'm 
looking at a PowerBook in target mode right now, and its got 00 00 00 0F. To 
make matters more interesting, the PowerBook seems to comply with SBP-3, none 
of those values can be overwritten. Meanwhile, with your mini, everything can 
be overwritten (which complies with neither SBP-3 or 1394-1995...).

(For those playing along at home, we've been discussing this on irc. :)

-- 
Jarod Wilson
jwilson@redhat.com



