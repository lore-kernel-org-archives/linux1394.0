In-Reply-To: <425F72AD.2090003@informatik.uni-bremen.de>
References: <4257C68E.7010908@informatik.uni-bremen.de> <425EEB01.7050409@s5r6.in-berlin.de> <425F72AD.2090003@informatik.uni-bremen.de>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <0EE08A06-1DC7-4937-A2F1-3F71FAFFD65D@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: 1394 hang on SiS chipset
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 15 10:21:39 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394-devel@lists.sourceforge.net

Could you force the connnected device to be root/cycle master?

.n

On Apr 15, 2005, at 12:52 AM, Arne Caspari wrote:

> Stefan Richter wrote:
>
>>> "Running dma failed because Node ID is not valid"
>>>
>> I don't remember something like this being discussed before. Would  
>> it be possible + helpful to ignore the invalid value (as a local  
>> hack on the affected machine)?
>>
>
> Just ignoring this error does not work. Meanwhile I added some  
> debug messages to the firmware of the connected device and see that  
> there are constantly ISO cycle timeout interrupts generated. I  
> guess there is a bug in the SiS chipset and there is nothing we can  
> do about :-(
>
> Thanks,
>
>  Arne
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real  
> users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>




