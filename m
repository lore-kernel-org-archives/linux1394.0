Message-ID: <48F8CA2D.1090308@joow.be>
Date: Fri, 17 Oct 2008 19:23:57 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78:	Port	FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>	
	<48F87FD1.8020907@s5r6.in-berlin.de> <48F8A597.1090105@joow.be>	
	<1224259809.1465.9.camel@dcm.evryx.com> <48F8BE6A.9010805@joow.be>
	<1224262993.1465.25.camel@dcm.evryx.com>
In-Reply-To: <1224262993.1465.25.camel@dcm.evryx.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Fri, 2008-10-17 at 18:33 +0200, Pieter Palmers wrote:
> 
>> Can I instruct juju to generate an interrupt on a specific packet? This 
>> would be good to facilitate sync.
>>
> 
> It depends what you mean by "specific packet".  As you know from
> libraw1394, you can already do interrupts "every N packets".  With juju
> directly, you could do "every N bytes of payload", where payload is
> defined as the bytes following the IEC61883 header, since juju can strip
> the header and store it in a separate buffer for you.
> 
> Do you mean something different by "specific packet"?
The following case:
"I want an interrupt every 364 bytes and the first interrupt should 
occur at cycle 300"

> 
>> In reality I haven't seen a device that sends variable length packets, 
>> but according to the spec that is a valid mode. Instead of 'blocking 
>> mode' (= sending fixed-length packets + zero-packets) there is also 
>> 'non-blocking mode' where the packets are variable length (with max 
>> length = length in blocking mode)
>>
> 
> Does your software decide explicitly between enabling "blocking mode" or
> "non-blocking mode", or do you just have to accept what the device
> decides and support both?

We always send blocking mode, since all devices accept it. We do have to 
support the nonblocking mode on reception since it might be that a 
device only supports that mode. In practice everyone uses blocking mode 
AFAICT.

> 
>>> Also, for the 0 length packets, is it actually sent as an ISO packet of
>>> length zero, or does it just appear as a skipped cycle with no ISO
>>> packet?
>> It is sent with a valid ISO packet that contains two quadlets of 
>> payload. These quadlets are the IEC61883 header.
>>
> 
> Okay, that's definitely a perfect application for the dual-buffer
> support of Juju.
> 
> Dual-buffer has been the default for a while, and we've been struggling
> with it because it's not a great fit for libdc1394 and libraw1394.
> Furthermore it's not supported by ohci 1.0.
> 
> I'd like to change Juju so it defaults to packet-per-buffer, which is a
> format much easier to document and explain, and all cards support it.
> It's also the right format to make libdc1394 and libraw1394 work
> robustly.
> 
> Then, you can enable dual-buffer with an explicit option by your
> application.  You could use this to do zero-copy assembly of your
> IEC61883 packets and interrupts on precise packet boundaries.  It would
> take some careful coding to make sure dual-buffer is used correctly in
> your application.  There is at least one guarantee you need to make:
> 
> There will be no more than N packets received for every 4096 bytes of
> payload.
> 
> As long as this is true for the protocol, where N is some finite number
> that you know (say 200), dual-buffer can work well for you.

I know dualbuffer is perfect for me, which is why I requested support 
for it when juju was announced ;). It makes my life a lot easier, and 
will result in a lot less cpu consumption.

Juju is good news for FFADO, if only I had the time to implement support 
for it.

Greets,

Pieter



