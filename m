Message-ID: <4792886E.9090201@s5r6.in-berlin.de>
Date: Sun, 20 Jan 2008 00:31:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>
	<4792823F.4070504@redhat.com>
In-Reply-To: <4792823F.4070504@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>> 	if {
>> 		expression;
>> 		expression;
>> 	} else
>> 		expression;
>> vs.		
>> 	if {
>> 		expression;
>> 		expression;
>> 	} else {
>> 		expression;
>> 	}
>>
>> linux/Documentation/CodingStyle recommends (mandates?) the latter, and
>> fw-sbp2.c already follows the latter.
> 
> Huh, I could have sworn that checkpatch.pl complained if one did the latter.
> Could be checkpatch that needs fixing though. :)

The one in 2.6.24-rc[68] accepts both forms without complaint.

Anyway, I see checkpatch merely as a helpful tool which became necessary
because CodingStyle became too voluminous to memorize.  :-/

...
>> Increase (and rename) the management orb reply timeout value
> 
> s/management/login/ was the only thing I'd change.

OK.
-- 
Stefan Richter
-=====-==--- ---= =-=--
http://arcgraph.de/sr/



