In-Reply-To: <4263EFC7.8000603@s5r6.in-berlin.de>
References: <4257C68E.7010908@informatik.uni-bremen.de> <426237C9.7030900@s5r6.in-berlin.de> <42636F31.6030000@informatik.uni-bremen.de> <4263EFC7.8000603@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <D175EAAB-3177-47A9-9CEE-A57C37B1E5F4@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: 1394 hang on SiS chipset
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 18 11:48:01 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

On Apr 18, 2005, at 10:35 AM, Stefan Richter wrote:

> Arne Caspari wrote:
>
>> They now manufacture a relay that plugs onto the parallel port of  
>> the computer that allows to switch off the power to the device :-P
>>
>
> OTOH they could simply replace the thing by the new small-form- 
> factor offer from Apple. It doesn't feature a parallel port, but  
> maybe its FireWire port actually works.
> -- 
> Stefan Richter
> -=====-=-=-= -=-- =--=-
> http://arcgraph.de/sr/
>
I'm all for that idea! *grin*

Arne - did you try clearing the computer's contender bit and then  
cause a bus reset? I don't know how you'd do that on linux.. but if  
you're missing cycle start packets, perhaps making the device cycle  
master would help...

.n


Niels Gabel -- FireWire CPU Software
Apple Computer, Inc.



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




