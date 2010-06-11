Message-ID: <4C11EA3E.9050205@ladisch.de>
Date: Fri, 11 Jun 2010 09:48:14 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 12/16] firewire: core: add CSR MAINT_UTILITY support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-13-git-send-email-clemens@ladisch.de>
	<4C113E74.8080802@s5r6.in-berlin.de>
In-Reply-To: <4C113E74.8080802@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> Implement the MAIN_UTILITY register, which is utterly optional
>> but useful as a safe target for diagnostic read/write/broadcast
>> transactions.
> 
> Hm. Does anybody want it?

I've used it, so there's at least one.  :)


Regards,
Clemens



