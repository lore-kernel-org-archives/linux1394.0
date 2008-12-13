Message-ID: <4943BAAC.8050705@s5r6.in-berlin.de>
Date: Sat, 13 Dec 2008 14:37:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [FFADO] #78: Port FFADO to the new firewire stack
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>	<067.1c5bf2b60117af7402e193cf633b4d7c@ffado.org>
	<493EC791.6070104@s5r6.in-berlin.de> <493EF36B.1080707@joow.be>
	<493FB972.9030804@s5r6.in-berlin.de>
In-Reply-To: <493FB972.9030804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: David Moore <dcm@MIT.EDU>, ffadotrac@ffado.org, Pieter Palmers <pieterp@joow.be>, ffado-devel@lists.sf.net

> Pieter Palmers wrote:
>> Stefan Richter wrote:
>>> Juju has the standard minimum 100ms SPLIT_TIMEOUT hardwired at the
>>> moment. Do you need more for some audio devices?
>>>
>>> I remember someone mentioning that certain IIDC cameras respond to some
>>> requests (which cause device reconfiguration) only long after the split
>>> transaction timeout, causing the FireWire drivers to take it as a failed
>>> request and as an unsolicited response.
>> This is exactly what happens with quite a lot of audio devices too, i.e.
>>  most bebob based devices. Without this workaround these devices cause
>> issues, especially when under high load.
[...]
>> On Tue, Dec 09, 2008 at 08:31:29PM +0100, Stefan Richter wrote:
>>> This is an item in "Finish the transaction layer" at
>>> http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-core .

PS:
David Moore commented earlier this year that he preferred a means to
modify the timeout of an individual transaction, instead of (or
factually alternatively to) changing the local node's SPLIT_TIMEOUT CSR.
http://marc.info/?l=linux1394-devel&m=120503702408635
The SPLIT_TIMEOUT CSR way however is the only practical one for those
who want to stick with libraw1394's API.
-- 
Stefan Richter
-=====-==--- ==-- -==-=
http://arcgraph.de/sr/



