Message-ID: <27dd34e60812102043l177d62cct4c6f9047eb58d5b@mail.gmail.com>
Date: Wed, 10 Dec 2008 20:43:34 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <27dd34e60812102041l49126817n10408302eaaea816@mail.gmail.com>
MIME-Version: 1.0
References: <mailman.289918.1228948683.15241.linux1394-devel@lists.sourceforge.net>
	<200812102244.mBAMi66h021835@turbo.physics.adelaide.edu.au>
	<27dd34e60812102041l49126817n10408302eaaea816@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

forgot to mention I am running on kernel 2.6.27.6

On Wed, Dec 10, 2008 at 8:41 PM, Dan Dennedy <dan@dennedy.org> wrote:
> On Wed, Dec 10, 2008 at 2:44 PM, Jonathan Woithe
> <jwoithe@localhost> wrote:
>> When presumedly running FFADO under juju you reported:
>>
>>> Pieter: I now get tons of
>>>
>>> 08953618222: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>>>  discrepancy
>>> 08953618237: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4810, 68100
>>> 00, 89900D1, 8AEBA6F, 693A0D1, 3, 4, 3, 105824465
>>> 08953618255: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8086
>>> 08953618273: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>>>  discrepancy
>>> 08953618287: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4811, 68110
>>> 00, 89910D1, 8AEC33C, 693A0D1, 3, 4, 3, 105827537
>>> 08953618304: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8087
>>> 08953618326: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>>>  discrepancy
>>> 08953618340: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4812, 68120
>>> 00, 89920D1, 8AEC83A, 693A0D1, 3, 4, 3, 105830609
>>> 08953618358: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8088
>>>
>>> Could that be due to the low split timeout or is it more likely
>>> indicating erroneous data in the callback?
>>
>> For what it's worth I've been working with some users who are reporting
>> these exact same "reconstructed CTR counter" messages while running under
>> the old stack.  Therefore it may not be a juju-specific thing.  In the case
>> of said users there may be a system configuration issue complicating matters
>> - we're still working that through.  I just put this out there in case it
>> helps in some way.
>
> I was just doing some testing for the polling issues, and I noticed
> that dvgrab is reporting a lot of dropped frames on the new firewire
> stack whereas it is not on ieee1394. Dropped frames are reported when
> there is an internal buffer overflow between the 1394 reader and file
> writer threads. However, it is also reported when the reader is told
> there was packet loss by the kernel module.
>
> Then, I tested libiec61883/examples/test-dv and redirected the
> captured raw DV to /dev/null to run a much simpler test, and it
> reports packet loss quite frequently - more than 1 per second!
> liebiec61883 has a strategy to use previous frames' packets when there
> is a missing packet to make a more usable file for frame-oriented
> seeking and edited. So, it is kinda hard sometimes to see the packet
> loss, but I definitely do see some artifacts around the timecodes the
> dvgrab reported. So, this is not just a problem of bad reporting but
> real data loss.
>
> --
> +-DRD-+
>



-- 
+-DRD-+



