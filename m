Message-ID: <467626F9.50409@joow.be>
Date: Mon, 18 Jun 2007 08:32:25 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
References: <20070515001823.0a2ab3e4.nova@viator.si>	
	<46496E7E.40901@joow.be>	<46499295.8010009@s5r6.in-berlin.de>	<1182116889.4624.40.camel@wonko>
	<4675B46F.5010102@s5r6.in-berlin.de>
In-Reply-To: <4675B46F.5010102@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, Nova Viator <nova@viator.si>

Stefan Richter wrote:
> Nova Viator wrote:
>> hi all!
>>

[...]

>> LibFreeBoB MSG: FreeBoB Streaming Device Init
>> LibFreeBoB MSG:  Using FreeBoB lib version libfreebob 1.0.0
>> LibFreeBoB MSG:  Device information:
>> LibFreeBoB MSG:  Device options:
>> LibFreeBoB MSG:   Port                     : 0
>> LibFreeBoB MSG:   Device Node Id           : -1
>> LibFreeBoB MSG:   Samplerate               : 48000
>> LibFreeBoB MSG:   Period Size              : 1024
>> LibFreeBoB MSG:   Nb Buffers               : 3
>> LibFreeBoB MSG:   Directions               : 0
>> LibFreeBoB ERR: possible raw1394 error: Invalid argument
>> LibFreeBoB ERR: Event buffer underrun on capture connection 0
>> Aborted
>> prak:~#
> 
> Hmm, I'm not experienced with FireWire streaming appliations, so this
> doesn't tell me a lot.  What about "dmesg | tail" right after you got
> the invalid argument/ buffer underrun error?
> 
> What card is it?  I.e. "lspci" or shorter "lspci | grep 1394".
> 

I also have seen 'Invalid argument' errors on one of my machines, but I 
did't get to debugging this yet. They started appearing at some point 
on that machine. (around February 2007, or was it when I upgraded to 
Fedora6). This machine was one of my development machines and has 3 
firewire host controllers that all worked fine before.

Something happened, that's for sure. But I didn't figure it out yet. 
(and it will take another month before I have time to do it).

Greets,

Pieter



