Message-ID: <493FB972.9030804@s5r6.in-berlin.de>
Date: Wed, 10 Dec 2008 13:43:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [FFADO] #78: Port FFADO to the new firewire stack
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>	<067.1c5bf2b60117af7402e193cf633b4d7c@ffado.org>
	<493EC791.6070104@s5r6.in-berlin.de> <493EF36B.1080707@joow.be>
In-Reply-To: <493EF36B.1080707@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>, Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net, ffadotrac@ffado.org, ffado-devel@lists.sf.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>> Juju has the standard minimum 100ms SPLIT_TIMEOUT hardwired at the
>> moment. Do you need more for some audio devices?
>>
>> I remember someone mentioning that certain IIDC cameras respond to some
>> requests (which cause device reconfiguration) only long after the split
>> transaction timeout, causing the FireWire drivers to take it as a failed
>> request and as an unsolicited response.
> 
> This is exactly what happens with quite a lot of audio devices too, i.e.
>  most bebob based devices. Without this workaround these devices cause
> issues, especially when under high load.

Until now I wasn't aware that this is a practical issue, which is why...

Adrian Knoth wrote:
> On Tue, Dec 09, 2008 at 08:31:29PM +0100, Stefan Richter wrote:
>> This is an item in "Finish the transaction layer" at
>> http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-core .

...I didn't work on this yet.

> Ok. Is there an estimated kernel version when this will be available? ;)

2.6.30-rc1 perhaps.
-- 
Stefan Richter
-=====-==--- ==-- -=-=-
http://arcgraph.de/sr/



