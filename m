From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Tag matching / multi-channel support
Message-ID: <20030115045927.C15912@morpheus>
References: <20030115035041.A15758@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030115035041.A15758@morpheus>; from dmaas@maasdigital.com on Wed, Jan 15, 2003 at 03:50:41AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 02:00:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Travis Griggs <tgriggs@keyww.com>

I've also made ohci1394 allocate the legacy IT context on-demand now,
so new rawiso-based programs can use all of the available DMA contexts
if they want.

Note that ohci1394 allocates the legacy IR context only when someone
is listening to an ISO channel with the old API. However, since the
old API allows an ISO packet to be transmitted at any time (:[) , the
legacy IT context is allocated on the first transmission attempt, and
then never freed until the module is reloaded. (this is an improvement
over the old situation, where the IT context was allocated at
module-load time then and never freed).

So, users who want to use all of the available DMA contexts should
just avoid running any program that uses the legacy ISO transmission
API.

Also note that I've always had trouble getting the old ISO
transmission API to work, so consider this change "lightly tested".
(I tested the IR allocation change pretty extensively)

Regards,
Dan



