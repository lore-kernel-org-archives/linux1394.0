Message-ID: <438C7B5A.2080603@Nomadics.com>
From: Virgil Smith <Virgil@Nomadics.com>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <43879E4F.1040109@s5r6.in-berlin.de> <20051127052836.GD20781@conscoop.ottawa.on.ca> <4389B72A.2040804@s5r6.in-berlin.de> <20051128223003.GO20781@conscoop.ottawa.on.ca> <438B9BE3.3070200@s5r6.in-berlin.de> <20051129054308.GS20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051129054308.GS20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 08:02:05 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 1394 devel <linux1394-devel@lists.sourceforge.net>

>>OTOH the problem with phys DMA should rather be solved in the driver 
>>stack which enables phys DMA.
>>    
>>
>I agree.  Unfortunately it's impossible to solve for everyone.  Most
>sbp2 users will want it enabled, but security-conscious people will want
>it off.  I don't know what a sane default is (so let's stick with what
>we've got.. in any case, that's beyond the scope of this discussion.
>  
>
Just so its known to the dev list, there are devices that will not 
function without the use of Phys DMA (at the very least one).  I lost a 
lot of time trying to support a device that required the use of "unified 
transactions".  To support that via raw1394 requires a patch to 
ohci1394.c to adjust the value of the PhysUpperBound register in order 
to open up a non-phys DMA region that "auto-acks" packets.  
Unfortunately, that usage is unstable due to problems with OHCI (tested 
with a TI based OHCI chip).  I have not had time to write a properly 
tested/documented report to the list, but I wanted to mention it here.  
This thread might lead to a revisiting of the phys DMA 
enabling/disabling code and combined with my previous posts concerning 
the PhysUpperBound register might lead someone to attempt supporting 
non-phys DMA unified transactions.  Based on my experiences that would 
be ill-advised.

I am not at liberty to identify the device in question, but it is not an 
sbp2 (or other standard protocol) device.





