From: Ben Collins <bcollins@debian.org>
Subject: Re: SCSI Hotplug Patch?
Message-ID: <20030709134056.GL5830@phunnypharm.org>
References: <20030709131457.GK5830@phunnypharm.org> <NDBBLGIKBJENLAMOLFHGAEBFCLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGAEBFCLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 08:08:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

On Wed, Jul 09, 2003 at 07:52:04AM -0700, Mark Knecht wrote:
> Thanks for the fast response Ben.
> 
> Sorry for being dense, but which define do I uncomment? sbp2.c is about 3200
> lines long, and I am grepping 34 #define statements... ;-)
> 
> I see a note from 03/07/01 about undefining SBP2_SUPPORT_INITIAL_BUS_SCAN,
> but that doesn't sound quite right as I don't see this in sbp2.c anywhere
> except in this comment.

Look for SBP2_USE_SCSI_ADDREM_HACK.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



