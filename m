Message-ID: <4C1119A9.2090708@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 18:58:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 06/16] firewire: core: add CSR RESET_START support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-7-git-send-email-clemens@ladisch.de>
	<4C1117A4.3010800@s5r6.in-berlin.de>
In-Reply-To: <4C1117A4.3010800@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> This implements the RESET_START register (as a dummy) to make the Base
>> 1394 Test Suite happy.
> 
> This is a weak reason.  A better one would be that this register is
> going to be used in support of CSR_STATE_{SET,CLEAR} and SPLIT_TIMEOUT.
> Best would be to implement those ones first, and *then* RESET_START.

Correction:  Strike SPLIT_TIMEOUT, it is unchanged by command reset.

So, since you have a follow-up patch that makes RESET_START do something
extremely useful (clear STATE_*.abdicate), this patch here could perhaps
go in. :-)
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



