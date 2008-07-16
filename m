Message-ID: <487DE038.8080902@joow.be>
Date: Wed, 16 Jul 2008 13:49:12 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>	<1215984773.7646.3.camel@pisces.mit.edu>	<487B20A4.10509@joow.be>	<487B919D.2010008@s5r6.in-berlin.de>	<487C696C.5030909@joow.be>
	<487CCCAC.6090506@s5r6.in-berlin.de> <487DACB8.9040408@joow.be>
	<487DBB6B.5020201@s5r6.in-berlin.de>
In-Reply-To: <487DBB6B.5020201@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Stefan Richter wrote:
>>> Needless to say,
>>> whenever the flag is 1, it's a performance killer for SBP-2 and for IP
>>> over 1394.
>> I don't see why it should be a performance killer... but then again I 
>> don't know SBP-2 nor IP-over-1394. I would assume that they also have to 
>> byte-swap their payload, so I don't really see the performance hit.
> 
> In case of SBP-2 and IP over 1394, the payload needs to be passed
> through untouched.
In that case it's not possible indeed, unfortunately.

Greets,

Pieter



