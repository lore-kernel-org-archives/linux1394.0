Message-ID: <3DB42C08.8040808@mobileye.com>
From: Eyal Bagon <eyal@mobileye.com>
MIME-Version: 1.0
Subject: Re: debugging IEEE1394
References: <200210202048.g9KKmObi015973@hirsch.in-berlin.de> 	<3DB3E7B1.1050908@mobileye.com> <1035209950.21042.2.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 09:33:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

will these drivers solve my problem ? where can I find a version of them 
that contains the correct patches that will allow me to be able to see 
the correct nodes on the ieee bus ?

Dan Dennedy wrote:
> On Mon, 2002-10-21 at 07:40, Eyal Bagon wrote:
> 
>>>All drivers/ieee1394/ of 2.4.19 should compile in 2.4.18, except
>>>for video1394 and dv1394.
>>
>>I mostly need the video1394 and dv1394 - I need to connect a camera to 
>>my system. is there a way to install the new drivers ?
>>
> 
> Then I suggest that you just use the old drivers in kernel 2.4.18 if you
> are not capable of upgrading to kernel 2.4.19. dv1394 is not necessary
> for DV work. Most of the applications still use raw1394 and video1394,
> which are known to be reliable for DV or Digital Camera work in kernel
> 2.4.18.
> 
> 
> 

On Wed, Oct 16, 2002 at 07:07:23PM +0200, Eyal Bagon wrote:

 > hello
 >
 > it seems that we are getting closer - I received :
 >
 > <7>ohci1394_0: Received OHCI evt_* error 0x3
 > <3>ieee1394: ConfigROM quadlet transaction error for node 00:1023
 >
 > where should I look next ?


Looks like you are hitting a device that needs to be enabled. We've seen
this before. Check the list for a patch.





