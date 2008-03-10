From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: busy_timeout register defaults
Date: Mon, 10 Mar 2008 00:35:23 -0400
References: <200803060015.40357.jwilson@redhat.com>
	<47D419DC.6020702@s5r6.in-berlin.de>
	<200803091409.22638.jwilson@redhat.com>
In-Reply-To: <200803091409.22638.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803100035.24241.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Sunday 09 March 2008 02:09:22 pm Jarod Wilson wrote:
> On Sunday 09 March 2008 01:09:48 pm Stefan Richter wrote:
> > Jarod Wilson wrote:
> > > Stefan, I wonder if there might be an Apple firmware update that
> > > corrects this on your end?
> >
> > EFI firmware and SMC firmware are the same as the last ones available
> > from Apple.  I am not aware of any other updates.
>
> [...]
>
> > Shipped in 10/2006, was a Core Duo 1.66, grew a Core 2 Duo in the
> > meantime.
>
> Huh. All your dmidecode output matches up exactly with mine, so it seems
> the only real difference between our hardware is that you've got an
> upgraded processor, but I dunno how that could be relevant to target disk
> mode...

Its not. I'm an idiot. I was using my powerbook to read the config rom off my 
mini in target disk mode, and the first two attempts resulted in kernel 
panics in handle_at_packet when connecting to the thing (2.6.25-rc3-something 
kernel). The third try was with a 2.6.24 kernel. What I neglected to take 
into account was that the first two attempts had got far enough into the 
connection process as to overwrite the register. My mini when rebooted into 
target disk mode just now, and read with a non-crashing kernel, does indeed 
yield 0f 00 00 00 in its BUSY_TIMEOUT register. Oops.

-- 
Jarod Wilson
jwilson@redhat.com



