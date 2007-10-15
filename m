Message-ID: <4713CD51.9090107@s5r6.in-berlin.de>
Date: Mon, 15 Oct 2007 22:28:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/7] firewire: log errors to give some clues to users
	and devs when on various failures.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202336.29219.86486.stgit@gandelf.nowhere.earth>
	<47080EE3.1060902@s5r6.in-berlin.de>
	<20071015200154.GG8543@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071015200154.GG8543@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> On Sun, Oct 07, 2007 at 12:40:35AM +0200, Stefan Richter wrote:
>> Yann Dirson wrote:
...
>>>  	/* First read the bus info block. */
>>>  	for (i = 0; i < 5; i++) {
>>> -		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE)
>>> +		if (read_rom(device, i, &rom[i]) != RCODE_COMPLETE) {
>>> +			fw_error ("error reading bus info block, ignoring device.\n");
>>>  			return -1;
>>> +		}
...
>> This is unnecessary.  The caller will log a message after the last
>> unsuccessful retry.
> 
> Right, however, it just says "giving up on config rom", which does not
> say much on what went wrong precisely.
> 
> But maybe they can be turned into debug messages instead, and the
> "ignoring device" part could be dropped as redundant.  Would that fit ?

Yes, could be useful.  Not getting the bus info block at first attempt
might be a fairly common condition though.  Let's add it.  _If_ it
becomes too noisy, we still can move it to the caller to log only the
last failure or just back it out again.
-- 
Stefan Richter
-=====-=-=== =-=- -====
http://arcgraph.de/sr/

