From: Ben Collins <bcollins@debian.org>
Subject: Re: ohci1394 trm and rcv tasklet scheduling and unsolicited response msgs
Message-ID: <20030519200550.GG7136@phunnypharm.org>
References: <1053374793.1903.4045.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1053374793.1903.4045.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 13:49:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Is there any way to ensure that if both tasklets get queued up for
> execution that we can guarantee that the dma_trm_tasklet() executes
> before dma_rcv_tasklet()?
> 
> Thanks for any help anyone can provide.

I remember this being a problem a long time ago when bottom halves were
first implemented. I'm not sure how we got back to that point. Before,
the logic was to handle the trm task immediately (not schedule it). I'll
look at this. Thanks for tracking it down.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



