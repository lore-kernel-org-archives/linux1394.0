From: Jeff Garzik <jgarzik@pobox.com>
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
Message-ID: <20050710032914.GA13883@havoc.gtf.org>
References: <200507091237.j69Cbtrv003425@einhorn.in-berlin.de> <1120922306.5008.5.camel@mulgrave> <20050709233138.GT29099@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050709233138.GT29099@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 20:31:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: James Bottomley <James.Bottomley@SteelEye.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Sat, Jul 09, 2005 at 07:31:38PM -0400, Ben Collins wrote:
> Thing is, these don't seem to be working for SBP2. I assume these
> conversions came from libata

Incorrect.


> (since that's the only other user of them).

Incorrect.


> Was the logic compared to the SBP2 conversions before
> being moved over to using them?

Ask Al Viro, the author of the changes in question.


> Reverting this portion wont break anything, correct?

Probably correct.

	Jeff






