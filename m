Message-ID: <45C4AAFA.3050208@s5r6.in-berlin.de>
Date: Sat, 03 Feb 2007 16:32:10 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] ieee1394: cycle timer read extension
	for	raw1394/libraw1394
References: <45BA5CFD.6070900@joow.be>
	<45BB27AF.7030007@s5r6.in-berlin.de>	<45BB2D67.7030608@joow.be>
	<45BB4A33.4070206@s5r6.in-berlin.de>
	<tkrat.e06f68103e99e517@s5r6.in-berlin.de>
	<45C49A88.4050809@joow.be>
In-Reply-To: <45C49A88.4050809@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, linux-kernel@vger.kernel.org

Pieter Palmers wrote:
> Stefan Richter wrote:
...
>>   - Fix integer overflow.
> I had to use 1000000ULL instead of USEC_PER_SEC to avoid weird behavior.

OK, I'll change that and will wait for...

> I can't test it right now, but I'll report later.

...your and Dan's ACK before I commit the patch.
-- 
Stefan Richter
-=====-=-=== --=- ---==
http://arcgraph.de/sr/



