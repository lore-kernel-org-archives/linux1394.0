From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030109095742.A23877@morpheus>
References: <1042115885.1750.10.camel@jeckle>
Mime-Version: 1.0
In-Reply-To: <1042115885.1750.10.camel@jeckle>; from mxs@adv.sonybpe.com on Thu, Jan 09, 2003 at 12:38:06PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 06:58:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <mxs@adv.sonybpe.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Wait, I just thought of something - right now the iso reception code
uses buffer-fill mode, where one buffer corresponds to one page of
memory (usually 4096 bytes). I could fairly easily add a parameter to
break each page into more than one buffer... If you plan to receive
very small packets you could just use many buffers/page, and you'd get
interrupts much sooner that way. Sound good?

Dan




