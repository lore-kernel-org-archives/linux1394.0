Date: Sat, 10 Jun 2006 17:38:59 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH] kthread conversion: convert ieee1394 from kernel_thread
Message-ID: <20060610163859.GA24081@infradead.org>
References: <20060610143100.GA15536@sergelap.austin.ibm.com>
	<20060610144205.GA13850@infradead.org>
	<448AE12E.5060002@s5r6.in-berlin.de>
	<20060610154213.GA19077@infradead.org>
	<1149957286.4448.542.camel@grayson>
Mime-Version: 1.0
In-Reply-To: <1149957286.4448.542.camel@grayson>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: lkml <linux-kernel@vger.kernel.org>, Christoph Hellwig <hch@infradead.org>, weihs@ict.tuwien.ac.at, Stefan Richter <stefanr@s5r6.in-berlin.de>, bcollins@debian.org, "Eric W. Biederman" <ebiederm@xmission.com>, "Serge E. Hallyn" <serue@us.ibm.com>, linux1394-devel@lists.sourceforge.net

On Sat, Jun 10, 2006 at 12:34:46PM -0400, Ben Collins wrote:
> 1394 bus rescanning takes a _lot_ longer than a PCI rescan. If we don't
> do this in a kthread, then we have to do it as a tasklet, and take a
> chance of stalling for a few seconds (not ms), preventing other
> tasklet's from running. Suboptimal, IMO.

This is just user-initiated FC rescans.  And I doubt they take as long
as parallel scsi rescans which can go into the minutes range easily.
Nothing will be stalled by calling this except the caller, which would
usually be echo called from some shell, something the user can put in
the background using job control.




