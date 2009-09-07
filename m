Message-ID: <4AA55EE5.10102@s5r6.in-berlin.de>
Date: Mon, 07 Sep 2009 21:28:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/6] firewire: ohci: fix Self ID Count register mask
	(safeguard against buffer overflow)
References: <tkrat.85bb80d9295444c1@s5r6.in-berlin.de>,
	<tkrat.e40ffd9ba52485e5@s5r6.in-berlin.de>
	<4AA5575E.6620.3D14E038@pageexec.freemail.hu>
In-Reply-To: <4AA5575E.6620.3D14E038@pageexec.freemail.hu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: pageexec@freemail.hu
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, stable@kernel.org

pageexec@freemail.hu wrote:
> On 6 Sep 2009 at 18:49, Stefan Richter wrote:
> 
> added stable as .30 is affected, possibly older kernels as well, i didn't check.

The mistake which is fixed here is present since firewire-ohci was added 
in 2.6.22.  However, for a smooth submission to stable, the patched file...

>> --- linux-2.6.31-rc9.orig/drivers/firewire/ohci.c
>> +++ linux-2.6.31-rc9/drivers/firewire/ohci.c

...has to be drivers/firewire/fw-ohci.c in kernels before 2.6.31-rc1.

As hinted at in the changelog, I personally don't consider the fix 
urgent because there are a few more self ID consistency checks in place 
which catch a variety of real and theoretical corruptions, but I don't 
claim that I'm appropriately aware of all possibilities.
-- 
Stefan Richter
-=====-==--= =--= --===
http://arcgraph.de/sr/



