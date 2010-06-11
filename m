Message-ID: <4C11EA21.3020005@ladisch.de>
Date: Fri, 11 Jun 2010 09:47:45 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 07/16] firewire: core: add CSR SPLIT_TIMEOUT support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-8-git-send-email-clemens@ladisch.de>
	<4C1120F8.3040909@s5r6.in-berlin.de>
In-Reply-To: <4C1120F8.3040909@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> +	cycles = min(cycles, 3u * 8000u); /* maximum OHCI timeout */
> 
> Am I missing something in OHCI?  It looks to me as if OHCI supports the
> same maximum as IEEE 1394 prescribes, i.e. 7 * 8000 + 7999 cycles.

OHCI has a three-bit seconds field for the response packet timeout, but
the comparison against the cycle timer seconds fields is done with
signed arithmetic, so, including the times that are considered 'late',
the timeout can have values from -4 * 8000 to 3 * 8000 + 7999 cycles.

When the timeout is 3*8000+1 cycles and the current frame is the last
frame in a second, the response timeStamp.cycleSeconds would be four
seconds larger than the current cycleTimer.cycleSeconds, so this
comparison would already overflow.


Regards,
Clemens



