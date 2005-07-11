From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: raw1394 backlog (was Re: Sync with Linus, getting back to fluid
 development)
Message-Id: <20050712110445.654c6178.unrau@papillon.ru>
In-Reply-To: <42D2BCE0.6080809@s5r6.in-berlin.de>
References: <20050710000704.GB2972@phunnypharm.org>
	<42D2BCE0.6080809@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 22:05:10 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Ben Collins wrote:
> > If there are any outstanding issues that have not been resolved,
> > bring them up now.
> 
> Here is an issue brought up in May, but I don't know if this is one to
> be resolved soon. According to the submitter,
>   - raw1394 grabs host_info_lock unnecessarily and may lock dead on SMP
>     if userspace is unresponsive,
>   - write requests to ARM buffers may consume memory endlessly and lead
>     to a DoS condition if userspace is unresponsive.
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=111686572002047
> 
> I don't use raw1394 as a programmer and can't give qualified commments on
> the problem report and proposed solution. Mathias, maybe you should repost
> patch and explanation to have them discussed.

I use raw1394 with ARM buffer and transfer to 2 ARM buffers video
frames (~3Mb each) with async write transaction on speed ~20Mb/sec.
On SMP kernel PC very fast deadlock.


About one more problem with host_info_lock I already wrote:
http://sourceforge.net/mailarchive/message.php?msg_id=10720946
http://sourceforge.net/mailarchive/message.php?msg_id=11553360

To resolve it problem I offer change spinlock host_info_lock
to read/write lock. Currently I test it on 2.4 kernel, and if
it interest, I may release path for 2.6 kernel.


-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



