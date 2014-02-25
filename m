Date: Tue, 25 Feb 2014 16:46:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
Message-ID: <20140225164658.12fc22f7@stein>
In-Reply-To: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 25 Peter Hurley wrote:
> Stefan,
> 
> This v2 series which fixes the LSI FW323 register access failures
> separates the software_reset() into two versions:
[...]
> Jay,
> 
> Can you test this on your FW323 (I already did on mine) and verify
> this fixes the issue?

BTW, did I ask you two already this question:  How frequently does this
failure occur?  I believe to have it seen one single time on my FW323
[11c1:5811] (rev 61).  And I believe this happened some time after
bd972688eb24 "firewire: ohci: Fix 'failed to read phy reg' on FW643
rev8".  I am rebuilding the kernel with CONFIG_HZ=100 instead of 1000 and
will see whether this increases chance to reproduce the issue that this
series is to address.

There was one other reporter from whom I haven't gotten additional detail
yet (https://bugzilla.kernel.org/show_bug.cgi?id=65151).
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



