Message-ID: <4C1117A4.3010800@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 18:49:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 06/16] firewire: core: add CSR RESET_START support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-7-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-7-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> This implements the RESET_START register (as a dummy) to make the Base
> 1394 Test Suite happy.

This is a weak reason.  A better one would be that this register is
going to be used in support of CSR_STATE_{SET,CLEAR} and SPLIT_TIMEOUT.
Best would be to implement those ones first, and *then* RESET_START.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



