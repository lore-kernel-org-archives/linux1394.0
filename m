From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Ok to break 2.4.x compat in trunk
Message-ID: <20021223170811.A13829@morpheus>
References: <20021223192928.GA28606@hopper.phunnypharm.org> <3E077DAB.1000902@ict.tuwien.ac.at> <20021223214141.GB28606@hopper.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021223214141.GB28606@hopper.phunnypharm.org>; from bcollins@debian.org on Mon, Dec 23, 2002 at 04:41:41PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 14:09:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Here is an idea - how about the trunk is 2.5 only, and the "2.4"
branch is actually the same 2.5 code, plus whatever compatibility
hacks are necessary (no matter how ugly)?

This way there is no "ugly" code in trunk, but the 2.4 branch should
be similar enough that bug fixes and features will be trivial to
backport.

This would give me an incentive to keep the 2.4 code up to date. I do
not look forward to complex backporting work and testing on two
kernels. (In fact my original plan was to maintain a patch that
restores 2.4 support to the trunk - the "2.4 = 2.5+compat" idea would
be cleaner I think...)

Regards,
Dan



