Date: Mon, 3 Mar 2014 00:11:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
Message-ID: <20140303001150.7e6a5c3b@stein>
In-Reply-To: <530CCC34.7080009@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140225164658.12fc22f7@stein>
	<530CCC34.7080009@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 25 Peter Hurley wrote:
> I'm wondering if this patch series might address the msi quirk for
> the FW643 rev 6?
> 
> What were the symptoms with that?

This was added by https://git.kernel.org/linus/9993e0fe0f5f which was
prompted by this thread: "Kernel 2.6.36.*", December 2010,
http://marc.info/?t=129159442100001
Looks all unrelated to phy--link interface startup.
-- 
Stefan Richter
-=====-====- --== ---==
http://arcgraph.de/sr/



