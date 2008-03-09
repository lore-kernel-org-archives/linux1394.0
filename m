From: Jarod Wilson <jwilson@redhat.com>
Subject: busy_timeout register defaults (was: ...set sane transaction retry
	limits...)
Date: Sun, 9 Mar 2008 01:17:05 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<47D186C9.5070209@s5r6.in-berlin.de>
	<200803071420.22014.jwilson@redhat.com>
In-Reply-To: <200803071420.22014.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803090117.05873.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Friday 07 March 2008 02:20:21 pm Jarod Wilson wrote:
> On Friday 07 March 2008 01:17:45 pm Stefan Richter wrote:
> > Jarod Wilson wrote:
> > > At the moment, the firewire stack doesn't try to set either a
> > > retry_limit or cycle_limit in the BUSY_TIMEOUT register for the
> > > single-phase or dual-phase retry protocols, respectively. This is fine
> > > with many newer devices that have started to implement SBP-3
> > > compliance, because the SBP-3 spec breaks compliance with the 1394-1995
> > > spec, which SBP-2-only devices (should) be adhering to, which says to
> > > set their single-phase protocol retry limit to zero and dual-phase
> > > cycle_limit to either 0 (not supported) or 200.
> >
> > BTW, here is what my devices show as start value in busy_timeout:
> >
> > OXUF922, OXFW912, OXUF924DSB:		00 00 00 0F
>
> Same as the OXUF924 and OXUF922 I've looked at here.
>
> > OXFW911 (with 128 GB limit):		00 00 00 02
>
> I'll take a look at my own OXFW911 cases this weekend. Somehow, I bought 3
> different cases a few years back, and all three have that bridge...

Mine have 00 00 00 0F in 'em. They're all recently upgraded to firmware 
version 4.0.

> > INIC2430, PL3507, SYMFW*, TSB42AA9(A):	00 00 00 00
>
> So same as the PL3507 here.

As well as an Initio INIC-1430L I just found.

> > Apple Mac mini in target mode:		0F 00 00 00
>
> And this is the fun one... Looks like Apple has this byte-swapped on x86.

...but not on mine. I just checked my own x86 Mac Mini, and its got:

00 0C 80 0F

In other words, it says it supports for dual-phase and single-phase retry, but 
has default values that mix-n-match SPB-3 and 1394-1995. The cycle_limit of 
0xc8 (200 cycles) for dual-phase retry is the 1394-1995 default, SBP-3's 
default is 0x320 (800 cycles). The single-phase retry limit matches SBP-3 
though. Forgot to double-check what sort of writes I can or cannot do to the 
register.

Stefan, I wonder if there might be an Apple firmware update that corrects this 
on your end? Running dmidecode on mine says:

BIOS Information
        Vendor: Apple Computer, Inc.
        Version:     MM11.88Z.0055.B08.0610121326
        Release Date: 10/12/06

Its a Core Duo 1.66GHz model, purchased maybe about a year ago...


-- 
Jarod Wilson
jwilson@redhat.com



