From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: HDD not detected in kernel >=2.6.4
References: <200406012325.27531.Andreas.Klauer@metamorpher.de> <20040602025832.GI11678@phunnypharm.org> <200406021330.51600.Andreas.Klauer@metamorpher.de>
In-Reply-To: <200406021330.51600.Andreas.Klauer@metamorpher.de>
MIME-Version: 1.0
Message-Id: <200406052144.14620.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  5 12:45:02 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Am Wednesday 02 June 2004 13:30 schrieb Andreas Klauer:
> I added another 2.6.7-r2 dmesg file which includes sbp2-debug messages.
> Just re-download the tarball from my first posting or get it directly
> from http://www.metamorpher.de/files/dmesg-2.6.7-rc2-svn-sbp2

Do you suspect that the error is in sbp2.c directly? As far as I can tell 
(and that's not far, I don't understand the code very well), it does not 
even try to detect another device.

I tried to find out where the error messages come from a little by myself. 
The "Error parsing configrom for node 0-01:1023" seems to be because 'bi' 
is not initialized in csr1212.c:1226. bi->length is 0, but should be 4.
The for-loops before that walk through fine though. And I don't even know 
if this is "normal" or not, since I got the same error message in older 
kernels where both devices were detected and working.

I can play around with the code (add debug messages and such), but other 
than that I'm totally clueless on where to even start looking. I'd really
appreciate it if someone with more know-how could have a look.

TIA,
Andreas



