From: Nishanth Aravamudan <nacc@us.ibm.com>
Subject: Re: [PATCH] 18/34: ieee1394/video1394: replace interruptible_sleep_on() with wait_event_interruptible()
Message-ID: <20050222173733.GB2711@us.ibm.com>
References: <20050215220340.GN9231@conscoop.ottawa.on.ca> <20050221174623.GA2656@us.ibm.com> <20050222172902.GV9231@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050222172902.GV9231@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 22 09:39:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@lists.osdl.org

On Tue, Feb 22, 2005 at 12:29:02PM -0500, Jody McIntyre wrote:
> Please add a Signed-off-by: line.

Will do, I just wanted to get you a patch to test first. If it works,
I'll send an "official" one :)

> (more comments below)

<snip>

> > +			if (signal_pending(current)) {
> 
> Extra {.

Whoops, thanks for the catch. Let us know how the testing goes...

-Nish



