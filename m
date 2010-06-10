Message-ID: <4C112D0A.3010905@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 20:20:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 08/16] firewire: add CSR CYCLE_TIME write support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-9-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-9-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The specification requires that CYCLE_TIME is writable so that it can be
> initialized, so we better implement it.

Looks OK.

There is a certain danger here with malicious remote nodes though.  Any
opinions on that?  (Malicious nodes could simply reset the bus all the
time if they are on an evil trip.  So, maybe an assumption that write
accesses to CYCLE_TIME are not malicious is acceptable.)
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



