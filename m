From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/7] sbp2: re-enable posted writes for status fifo
In-Reply-To: <tkrat.53790e8c3c3ae40e@s5r6.in-berlin.de>
Message-ID: <tkrat.7248fd66bcfd23ef@s5r6.in-berlin.de>
References: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
 <tkrat.8119ec771a2cd7e6@s5r6.in-berlin.de>
 <tkrat.fd4f16ada3548b4f@s5r6.in-berlin.de>
 <tkrat.6c288bf3ab80645a@s5r6.in-berlin.de>
 <tkrat.53790e8c3c3ae40e@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 14:26:00 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

I wrote:
> Besides bringing back a very minor bandwidth tweak from Linux 2.6.15.x
> and older, this also fixes an interoperability regression:
> http://bugzilla.kernel.org/show_bug.cgi?id=6356

...or actually I _hope_ it does. The bug submitter did not test
this brand-new patch yet, he only confirmed that the patch in
2.6.16 which moved the FIFO above the middle address space was
the culprit. I will report back here once I get feedback from
the bug submitter.
-- 
Stefan Richter
-=====-=-==- -=-- -====
http://arcgraph.de/sr/




