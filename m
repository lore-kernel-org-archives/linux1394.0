Message-ID: <4165B550.5040404@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
References: <BAY9-F31h2wLCVYl4ma00003400@hotmail.com> <4165892F.9040105@controlnet.com> <41659DC8.8070001@controlnet.com>
In-Reply-To: <41659DC8.8070001@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 14:30:39 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
> Mark Knecht wrote:
> 
>> sean darcy wrote:
>>
>>>
>>> From: Mark Knecht
>>>
>>>>
>>>>    I have a 1394 conferencing camera and a 1394 camcorder here but 
>>>> have never used them under >Linux. If that is important for your 
>>>> original post then I'd be happy and interested in trying them out if 
>>>> >you can give me some input on what applications to try.
>>>>
>>>
>>> Great.  First just run gscanbus.  It should show a penguin in a 
>>> window representing your ieee1394 port. Click on the penguin. You 
>>> should see a bunch of info on your port.
>>>
>>> Then plug in your camcorder. Another icon should appear in your 
>>> gscanbus window, which represents your camera.
>>>
>>> That's it.
>>>
>>> All this works correctly for me under 2.6.8.1. Nothing under 2.6.9-rcx.
>>>
>>> thanks
>>>
>>> sean
>>>
>>>
>>>
>> Sean,
>>    So far so good. I had to emerge gscanbus I hadn't used it in so 
>> long. I see my OHCI controller hooked ot my drive and then my drive 
>> hooked to the camera. This is a Canon ZR10.
>>
>>    What now? I've never messed with recording video under Linux. I 
>> should. What would I use? Kino maybe?
>>
>> - Mark
>>
> 
> Hi again,
>    I built Kino. It comes up but tells me that the '1394 subsystem is 
> not loaded, all 1394 options are disabled'.
> 
>    I'm assuming this is for lack of proper 1394 modules and am now 
> rebuilding the kernel. If there is another reason please let me know.
> 
> - Mark
> 

Hi,
    OK - I got Kino working well enough to display live video coming 
from my Canon ZR10 camcorder, so I can report hat this sort of device is 
apparently working under 2.6.9-rc2-mm4-VP-S7(-UMP-noACPI which I added)

    If you need any info on how I built this kernel I can pass that 
along, online or off.

Cheers,
Mark



