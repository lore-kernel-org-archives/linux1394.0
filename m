Message-ID: <4165541C.7090906@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: does anyone have 1394 working on 2.6.9-rcX?   Works in 2.6.8!
References: <BAY9-F11zZXCkDDRqVf00017a51@hotmail.com>
In-Reply-To: <BAY9-F11zZXCkDDRqVf00017a51@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 07:37:23 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

sean darcy wrote:
>> If in_bus_reset is always 1, then this would seem to be the source
>> of your problem, since I assume it indicates you"re in a bus reset
>> loop.  This could be caused I guess by either a kernel driver bug
>> or a hardware or physical cabling issue.
>>
>>                         -Bill
> 
> 
> Thanks for the response.
> 
> I tried two cameras - each with two different cables.
> 
> Both cables and both cameras WORK with the Fedora  kernel-2.6.8-1.541.
> 
> No combination works with 2.6.9-rcx.
> 
> Also, with kernel-2.6.8-1.541 in_bus_reset is 0, just as you suspected.
> 
> Let's hope we can fix this before 2.6.9 goes out. I suppose the way to 
> find this is to backstep through the various 2.6.9 snapshots until it 
> starts working again. Is there  an easy way of finding which snapshots 
> had ieee1394 patches? I'm out all week, but I can try next weekend.
> 
> sean
> 
>
Sean,
    I don't have your original email. Hope I'm on topic.

    Just this weekend I built 2.6.9-rc2-mm4-VP-S7-UMP-noACPI under 
Gentoo. It's running great so far. Very low latency for my audio work.

    My best 1394 drive, an Icecube, is working fine. If it matterss to 
you, I use this drive under both Linux and Windows so it runs FAT32.

    I have a couple of other drives in the office that did not work well 
under 2.4 and they still do not work well under this kernel. So, for 
what it's worth I see no changes with 2.6.9-rcX but have done little 
real testing.

    I have a 1394 conferencing camera and a 1394 camcorder here but have 
never used them under Linux. If that is important for your original post 
then I'd be happy and interested in trying them out if you can give me 
some input on what applications to try.

    Hope this helps...

- Mark



