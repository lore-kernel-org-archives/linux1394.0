From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: A question for the rawiso and OHCI experts
Message-ID: <20030430203442.A5764@morpheus>
References: <1051740977.589.3352.camel@stevek> <20030430184133.A4716@morpheus> <1051747647.589.3413.camel@stevek> <20030430235950.GD372@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030430235950.GD372@phunnypharm.org>; from bcollins@debian.org on Wed, Apr 30, 2003 at 07:59:50PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 17:35:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Ben Collins (bcollins@debian.org) wrote:
> > I figured out the event code = 0x10 thing.  A very small blurb in the
> > OHCI spec says that software is responsible for clearing xferstatus in
> > the descriptor block when receiving via packet-per-buffer mode.  The
> > small patch below should fix it.  You'll probably want to verify that
> > this patch doesn't break buffer fill mode.
> 
> Nice. If folks can verify this, I'll apply it.

It works for me.

Dan



