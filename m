Message-ID: <449F96B2.1000807@joow.be>
Date: Mon, 26 Jun 2006 10:11:30 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [linux-audio-dev] ieee1394 deadlock on RT kernels
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>
In-Reply-To: <1151277118.2931.272.camel@mindpipe>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Lee Revell wrote:

>On Mon, 2006-06-26 at 01:08 +0200, Pieter Palmers wrote:
>  
>
>>Hi,
>>
>>We are experiencing 'soft' deadlocks when running our code (Freebob, 
>>i.e. userspace lib for firewire audio) on RT kernels. After a few 
>>seconds, I get a kernel panic message that signals a soft lockup.
>>    
>>
>
>Can we see the kernel panic message? ;-)
>
>  
>
no :p. I'm sorry for being a jerk, but I'm not going to type over that 
message just so that you can confirm that it indeed is a 'soft lockup' 
(or whatever it is called exactly) and that it occurs in the 
ohci1394_iso_unregister_tasklet. You'll have to take my word on it. If 
you need some specific part of the kernel message, you can get it. Tell 
me what you wqant and why, that way I can learn something from it.

Pieter




