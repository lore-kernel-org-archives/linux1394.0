Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1119931179.19799.70.camel@kino.dennedy.org>
References: <163ec726baf19bf0145f7b7b2d9558b3@key.net> <1119921026.19799.43.camel@kino.dennedy.org> <1119927107.19799.53.camel@kino.dennedy.org> <1119928926.19799.55.camel@kino.dennedy.org> <1119931179.19799.70.camel@kino.dennedy.org>
Message-Id: <251f9c45219c0838378f383a0385a8f3@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: latest svn commits fail quick on test program
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 13:57:27 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jun 27, 2005, at 20:59, Dan Dennedy wrote:

> On Mon, 2005-06-27 at 23:22 -0400, Dan Dennedy wrote:
>> On Mon, 2005-06-27 at 22:51 -0400, Dan Dennedy wrote:
>>> On Mon, 2005-06-27 at 21:10 -0400, Dan Dennedy wrote:
>>>> On Mon, 2005-06-27 at 16:45 -0700, Travis Griggs wrote:
>>>>> A week or so ago, I ginned up this stress test program that I was 
>>>>> using
>>>>> to try and identify the iso xmit hangs. It was working pretty well.
>>>>> Somewhere in the update stream, something's gone south with it. The
>>>>> source and makefile are attached.
>>>>>
>>>>> ./lotsasend -5
>>>>>
>>>>> will fail pretty quickly for me (tries to send data on channel 5).
>>>>>
>>>>> I was running 2.6.11.12 with the svn driver from a couple back and
>>>>> libraw1394 155 (with and without the patch Dan suggested).
>>>>>
>>>>> Now, I'm using the latest of each, compiled against 2.6.12.1.
>>>>
>>>> I still need to test some older revs to see what went wrong... It 
>>>> was
>>>> not even starting for me, but changing the prebuffer parameter 
>>>> (3rd)  of
>>>> the raw1394_iso_xmit_start() to 0 makes it work for me.
>>>
>>> I tested your program as written on various ieee1394 revs as far 
>>> back as
>>> 1230--over a year ago--with the same results as HEAD: fails to start,
>>> first poll times out. I also tried increasing the buf_packets param 
>>> and
>>> poll timeout. I did all my tests on 2.6.12. So, if you are certain 
>>> that
>>> you were using a ieee1394 rev from within the past year, then it 
>>> seems
>>> something in kernel 2.6.12 may have changed behaviour.
>>
>> Sorry, disregard the above, I had something wrong in my testing 
>> process.
>> Was running new stuff when I thought I was not. I am still working it
>> out.
>
> OK, module versions confirmed before tests, same results:
> $ dmesg
> [...]
> ohci1394: $Rev: 1226 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[16]
> MMIO=[e8926000-e89267ff]  Max Packet=[2048]
> ieee1394: raw1394: /dev/raw1394 device initialized
>
> $ ./lotsasend -5
> sent 0.000000 GB (channel 5)
> 23:38:01
> This cornhole-of-a-program wingnutted on me! (channel 5)
>
> Also, tested and verified revs 1269 and 1280. This is the failure to
> start I mentioned. Change prebuffer to 7 and:
> $ ./lotsasend -5
> sent 0.000000 GB (channel 5)
> Xmit dropped 1 packets! (channel 5)
> Xmit dropped 1 packets! (channel 5)
> Xmit dropped 1 packets! (channel 5)
> [...]
> sent 0.000480 GB (channel 5)
> [...]
>
> The dropped packets messages go away when I increase buf_packets to 50.

I'd like to get a working system, with the parameters. I know that old 
stuff works with this program, but intermittently dies. I've been 
slinging various versions around for the last day or so. Just adding to 
my confusion. I thought I'd try to remove some of the variability and 
go to a stock Debian kernel. Debian "testing" has 2.6.11 now. With 157 
of libraw, the lotsasend program I posted dies instantly.

Dan, can you confirm that the lotsasend program as posted dies 
regularly for you too? Across a variety of configurations? I think you 
said that. But I want to confirm. Once upon a time, that program 
happily traded data between 3 Linux configurations, 4 channels per.

I could trying all kind of version configurations to get the stuff to 
sync up, and wrap my arms tightly around it if I find it, or at this 
point, it just seems better to start building libraw with printfs in 
it, using the latest kernel/driver.

--
Travis Griggs
Objologist
"Conference calls: the appearance of doing work without the substance 
thereof" -- Bruce Boyer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




