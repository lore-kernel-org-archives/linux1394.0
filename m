From: Ben Collins <bcollins@debian.org>
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
Message-ID: <20050709175118.GB29099@phunnypharm.org>
References: <20050709162712.GB27347@phunnypharm.org> <200507091700.j69H0q5Y029204@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507091700.j69H0q5Y029204@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 10:52:03 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Sat, Jul 09, 2005 at 07:00:52PM +0200, Stefan Richter wrote:
> On  9 Jul, Ben Collins wrote:
> > If it was orphaned it was done so mistakenly. I maintain that code, and
> > linux1394.
> 
> sbp2 and eth1394 have been listed as orphan since linux-2.6.12.

Can't see how the most used driver in our repo can be considered orphaned.
I'm a little irritated that the change occured. I've sent a patch to Linus
to put SBP2 back under my name.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



