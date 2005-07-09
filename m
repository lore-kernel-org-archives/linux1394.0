From: Ben Collins <bcollins@debian.org>
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
Message-ID: <20050709233138.GT29099@phunnypharm.org>
References: <200507091237.j69Cbtrv003425@einhorn.in-berlin.de> <1120922306.5008.5.camel@mulgrave>
Mime-Version: 1.0
In-Reply-To: <1120922306.5008.5.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 16:32:20 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@SteelEye.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Ok, I see that the rw and ms 10byte conversions are in the scsi lib now.

Thing is, these don't seem to be working for SBP2. I assume these
conversions came from libata (since that's the only other user of them).
Is that correct? Was the logic compared to the SBP2 conversions before
being moved over to using them?

Reverting this portion wont break anything, correct? Just means we have
duplication of code (well, except that one works for us and the other
doesn't).

I'm going to revert this in my merge with Linus, but I will retain it in
our tree until we can figure out what the problem is.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



