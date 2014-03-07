Date: Fri, 7 Mar 2014 14:30:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 0/3] bm_work LOCK_COMPARE_SWAP fixes
Message-ID: <20140307143036.1feb64e9@stein>
In-Reply-To: <5319B4B2.8070500@hurleysoftware.com>
References: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
	<5319B4B2.8070500@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 07 Peter Hurley wrote:
> ping?
> 
> On 02/18/2014 08:19 AM, Peter Hurley wrote:
> > Stefan,
> >
> > This series fixes a problem with BUS_MANAGER_ID transaction failures
> > in bm_work causing needless bus resets.
[...]
> > This series also fixes a problem where a deferred bm_work prevents
> > an immediate bm_work from running.

I will get to reviewing it Real Soon Now.
-- 
Stefan Richter
-=====-====- --== --===
http://arcgraph.de/sr/



