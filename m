Date: Sat, 15 Feb 2014 00:54:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140215005432.48f78593@stein>
In-Reply-To: <52FE9A26.1040408@hurleysoftware.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<52FE6661.5030207@hurleysoftware.com>
	<20140214220717.36cb8ebe@stein>
	<52FE9A26.1040408@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 14 Peter Hurley wrote:
> I disagree that the workqueue subsystem guarantees one and only one
> execution context per work if the work is recycled (ie., the work function
> is changed at some point after the work is first queued).

Well, if that's the case, a fundamental assumption in fw-core's and
fw-sbp2's way of using workqueues goes out the window indeed.  Could be
fixed rather easily though.
-- 
Stefan Richter
-=====-====- --=- -====
http://arcgraph.de/sr/



