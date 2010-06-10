Message-ID: <4C10EB63.1050902@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 15:40:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 02/16] firewire: core: retry on local errors in bus manager
	election
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-3-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-3-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> When the candidate bus manager fails to do the lock request with which
> it tries to become bus manager, it assumes that the current IRM is not
> actually IRM capable and forces itself to become root.  However, if that
> lock request failed because the local node itself was not able to send
> it, then we cannot blame the current IRM and should not steal its
> rootness.
> 
> In this case, RCODE_SEND_ERROR is likely to indicate a temporary error
> condition such as exhausted tlabels or low memory, so we better try
> again later.

OK, plausible.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



