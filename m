Date: Sat, 10 Jun 2006 16:42:13 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH] kthread conversion: convert ieee1394 from kernel_thread
Message-ID: <20060610154213.GA19077@infradead.org>
References: <20060610143100.GA15536@sergelap.austin.ibm.com>
	<20060610144205.GA13850@infradead.org>
	<448AE12E.5060002@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <448AE12E.5060002@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: lkml <linux-kernel@vger.kernel.org>, Christoph Hellwig <hch@infradead.org>, weihs@ict.tuwien.ac.at, bcollins@debian.org, "Eric W. Biederman" <ebiederm@xmission.com>, "Serge E. Hallyn" <serue@us.ibm.com>, linux1394-devel@lists.sourceforge.net

On Sat, Jun 10, 2006 at 05:11:42PM +0200, Stefan Richter wrote:
> Serge, could you reduce your patch to the nodemgr part and resubmit?

I'd prefer ieee1394 would just stop creating these thread entirely.
Sure, rescaning the bus might take some time, but so do pci or especially
scsi bus rescans.  A user should expect his thread to block when he
writes to an attribute caled rescan.




