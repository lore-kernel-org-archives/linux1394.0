Message-Id: <220A655B-8047-47E1-B61B-C533145C925A@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A7BD5E2.4050709@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: Exports in the JuJu stack
Date: Fri, 7 Aug 2009 03:33:43 -0400
References: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
	<4A7BD5E2.4050709@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 7, 2009, at 3:21 AM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> It does not seem like the current (2.6.30) implementation of the   
>> firewire-core exports any access to the isochronous infrastructure  
>> to  other kernel modules, nor does it provide an API for adding  
>> units to  the ConfigRom.
>
> Current is 2.6.31(-rc) :-) and it does export iso and ROM functions  
> due to the firewire-net driver which was added post 2.6.30.

Sorry -- where should I be getting the sources from to be up-to-date  
with what is going on in firewire (still trying to get my bearings...)?

I'm going to be adding stuff for our work; I don't know if it will be  
interesting to other folks, but I suspect it might be -- it would be  
good to be doing work that at least could be merged...

Best regards,

B.J. Buchalter




