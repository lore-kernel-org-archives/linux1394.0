Message-ID: <4CB57FC2.9020509@kernel.org>
Date: Wed, 13 Oct 2010 11:45:38 +0200
From: Tejun Heo <tj@kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH unfinished update] firewire: sbp2: parallelize
	login/inquiry, reconnect, and shutdown
References: <tkrat.06dc43b96f9ab9bf@s5r6.in-berlin.de>
	<tkrat.1433473bc081daa9@s5r6.in-berlin.de>
	<tkrat.6dd361dadace9a41@s5r6.in-berlin.de>
	<tkrat.b190ad8b687a549a@s5r6.in-berlin.de>
	<4CB4EAA5.5010605@s5r6.in-berlin.de>
In-Reply-To: <4CB4EAA5.5010605@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hello,

On 10/13/2010 01:09 AM, Stefan Richter wrote:
> More extensive change but probably with simpler end result: Let
> sbp2_probe and sbp2_update perform login/scsi_add_device/reconnect
> directly.  sbp2_probe and sbp2_update are serialized per node, but
> (since 2.6.36 with cmwq) parallelized across nodes.

I don't know much about firewire details but just in case it helps.
libata does the ATA part of probing in parallel using the async
mechanism (which is a wrapper around workqueue now) and executes the
SCSI probing in a serialized context.  If SCSI parallel probing is
causing the problem, maybe firewire can do similar thing?  The
difference between using async and workqueue directly is only in how
things can be ordered.  There are cases where parallelizing probe is
easier with async but one way or the other it shouldn't matter too
much.

Thanks.

-- 
tejun



