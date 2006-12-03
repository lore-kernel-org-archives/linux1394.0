Message-ID: <45734C5E.9060707@s5r6.in-berlin.de>
Date: Sun, 03 Dec 2006 23:14:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] ieee1394: raw1394: some code reformatting
References: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>	<tkrat.7471b430897aceb2@s5r6.in-berlin.de>	<tkrat.6487940bc9163523@s5r6.in-berlin.de>
	<tkrat.89f4498670395743@s5r6.in-berlin.de>
	<20061203210927.136500@gmx.net>
In-Reply-To: <20061203210927.136500@gmx.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Alexander Neundorf wrote:
>> -	if ((req->req.sendb) == (unsigned long)NULL) {
>> -		/* init: set 0 */
>> +	if (req->req.sendb == 0)
>>  		memset(addr->addr_space_buffer, 0, req->req.length);
>> -	} else {
>> -		/* init: user -> kernel */
>> -		if (copy_from_user
>> -		    (addr->addr_space_buffer, int2ptr(req->req.sendb),
>> -		     req->req.length)) {
>> +	else
>> +		if (copy_from_user(addr->addr_space_buffer,
>> +				   int2ptr(req->req.sendb), 
> 
> 
> IMO removing these braces is no good idea. They can help in avoiding
> stupid mistakes which can happen if you insert/remove instructions
> after the condition. Is there some kernel-wide recommendation for this ?

There is no written rule nor unwritten consensus AFAIK. Stand-alone
clauses like

	if (cond) {
		one_liner;
	}

are often criticized, and rightly so. I admit it is a different matter
from if/else sequences and nested blocks. I actually had difficulties to
decide which style would be more appropriate in several of such cases
throughout raw1394.c. Maybe I'll resubmit a reduced version of this patch.
-- 
Stefan Richter
-=====-=-==- ==-- ---==
http://arcgraph.de/sr/



