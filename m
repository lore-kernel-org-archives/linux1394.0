From: Domen Puncer <domen@coderock.org>
Subject: Re: ieee1394/sbp2: use ssleep() instead of schedule_timeout()
Message-ID: <20050306142317.GA3845@masina.coderock.org>
References: <200503061052.j26Aq3EK005125@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200503061052.j26Aq3EK005125@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 06:24:17 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 06/03/05 11:52 +0100, Stefan Richter wrote:
> domen@coderock.org wrote:
> > Use ssleep() instead of schedule_timeout() to guarantee the task
> > delays as expected.
> 
> A slightly different patch went already into the linux1394 repo on
> February 3rd and 5th (revs 1263 and 1265). I don't know whether it made
> it into mainline yet.

Not in 2.6.11 yet, but it (msleep_interruptible version) is in -mm, so
disregard this patch.

Thanks,

	Domen



