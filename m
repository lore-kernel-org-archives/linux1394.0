Message-ID: <41BECE3C.5060602@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: linux1394 patches merged
References: <1102556231.3714.14.camel@kino.dennedy.org>	 <41B94A27.2010801@informatik.uni-bremen.de>	 <1102878505.13515.24.camel@kino.dennedy.org>	 <41BD4AAA.1050806@informatik.uni-bremen.de> <1102990336.13515.56.camel@kino.dennedy.org>
In-Reply-To: <1102990336.13515.56.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 14 03:29:00 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Mon, 2004-12-13 at 08:54 +0100, Arne Caspari wrote:
> 
>>Dan Dennedy wrote:
>>
>>
>>>What are you using for isochronous comms? Are you access the DMA
>>>contexts directly, which is something we are trying to avoid now, or
>>>making use of the highlevel iso API?
>>
>>Currently, I am using the highlevel. But my goal was to not use the 
>>highlevel API since it does not seem to provide the functionality required.
>>
>>I was not able to find out how to set up an isochronous receive in 
>>buffer-fill-mode, dropping the iso headers to user provided buffers 
>>using the highlevel. I think this functionality is just not there :-(
> 
> 
> My brief experiment from a while ago tells me the same. However, I was
> hoping you could extend the highlevel iso API to accomodate the changes.
> Hopefully, then, we can let raw1394 absorb the changes and not
> necessarily change the libraw1394 interface. I think there is already a
> provision for handling the sy, but it might not be working correct.
> Then, some little option can be added to specify header handling. I am
> not sure about how to handle to both user- and driver-based buffers.
> Currently, all buffers are driver-based and can be mmap-ed by the user
> space. Are you needing something like kiobuf?
> 


I guess it will go this way: I will implement it for the driver and if 
this works, it will be ported to the highlevel.

However, the first issue that needs to be resolved is that I can not 
unload any IEEE1394 module once it is bound to a device. It just blocks 
on a 'rmmod'.

  /Arne



