Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
From: James Bottomley <James.Bottomley@SteelEye.com>
In-Reply-To: <20050709174958.GA29099@phunnypharm.org>
References: <200507091237.j69Cbtrv003425@einhorn.in-berlin.de>
	 <1120922306.5008.5.camel@mulgrave> <20050709162712.GB27347@phunnypharm.org>
	 <1120926901.5008.12.camel@mulgrave>
	 <20050709174958.GA29099@phunnypharm.org>
Message-Id: <1120934480.5008.27.camel@mulgrave>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:42:02 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Sat, 2005-07-09 at 13:49 -0400, Ben Collins wrote:
> It's not the lock change that is breaking things, it's the RBC changes.
> SBP2 simply doesn't work (incorrect information read from the driver,
> which I assume is bad translation of the scsi commands caused by the
> changes).

The RBC changes were tested out by Al Viro and seemed to work well.

The intent of the changes looks good (bringing TYPE_RBC into SCSI where
it belongs and updating sd.c to handle RBC differences), so probably
what needs to happen is that we fix whatever's broken in the current
TYPE_RBC framework.

James





