Message-ID: <27dd34e60812072038r5477a46bl9f383f62c72dbd1a@mail.gmail.com>
Date: Sun, 7 Dec 2008 20:38:59 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: libraw1394-2.0.1?
In-Reply-To: <493BBBED.7010609@joow.be>
MIME-Version: 1.0
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493B987A.9010504@s5r6.in-berlin.de> <493BBBED.7010609@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, Dec 7, 2008 at 4:05 AM, Pieter Palmers <pieterp@joow.be> wrote:
> Stefan Richter wrote:
>>
>> Dan Dennedy wrote:
>>>
>>> On Mon, Dec 1, 2008 at 5:27 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de>
>>> wrote:
>>>>
>>>>  - the iso packet handlers are not called. Also mentioned by ppalmers
>>>>    in the ticket above. This could be libraw1394 using the wrong FDs
>>>>    for epoll (strace at least shows epoll for /dev/fw0 and /dev/fw1,
>>>>    so this seems to be fine) or the kernel not updating the FD.
>>>>
>>>>    Do you have an idea/guess? s5r6 adviced to check for IR, at least
>>>>    we have some: http://adi.loris.tv/iso-callbacks (around 00:05:42)
>>>
>>> Hmm, dvgrab and Kino use poll and have been working for DV for
>>> isochronous including transmission in Kino. So, fundamentally it
>>> should be working. Maybe there is something in the way ffado is
>>> initializing iso that is hitting a bug. Or is this specifically for
>>> multiple handles and calling the handler on each one?
>>
>> With dvgrab --- but not with kino ---, there is still this problem that
>> VIA VT630x in OHCI 1.0 mode stop their DMA context after one or a few
>> frames were received.  The VT630x cannot be convinced to restart the
>> context.  Jarod and to lesser extent I have looked into it a while ago
>> but didn't get to cause or solution yet.
>>
>> Adrian, which controller(s) are you using?
>
> I have already noticed that whether DMA on a host controller works or not
> can be very dependent on the settings passed at initialization. One of them
> e.g. only works properly with a power-of-two amount of packet_per_buffer
> descriptors. Don't ask me why.
>
> Also there seems to be a maximum amount of descriptors one can use,
> depending on the controller. TI controllers don't seem to have lots of
> issues, but e.g. 02 micro or VIA controllers do.

OK, so in the context of libraw1394, it does work with some exceptions
perhaps related to the kernel module strategy or some safe rule that
may need to be added for safe initialization. This is not something
then to hold up the next release of libraw1394.

-- 
+-DRD-+



