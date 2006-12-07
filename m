Message-ID: <4577F7C3.2070301@joow.be>
Date: Thu, 07 Dec 2006 12:15:15 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
	<1165474007.20144.23.camel@pisces.mit.edu>
In-Reply-To: <1165474007.20144.23.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

David Moore wrote:

>On Tue, 2006-12-05 at 10:46 -0500, Kristian Høgsberg wrote:
>  
>
>>I meant to Cc linux1394-devel and linux1394-user on this announcement,
>>but it slipped my mind:
>>
>>  http://lkml.org/lkml/2006/12/5/7
>>
>>It's a new, small firewire stack, written with focus on simplicity and
>>correctness.
>>    
>>
>
>Kristian,
>
>I'm one of the developers of libdc1394, and I think that a fresh rewrite
>Linux firewire drivers is not a bad thing.  I have some thoughts about
>isochronous transfers that I wanted to share with you:
>
>You're right that there are a lot of different implementations of
>isochronous transfer code sitting in the kernel right now.  The main
>cause of this (IMHO) is that the libraw1394 API is inadequate for many
>types of iso transfers.  That API basically requires one to do a copy
>for every received packet -- defeating the purpose of OHCI's
>sophisticated DMA engine.
>
>For a new iso API, I suggest this:  In user space, there should be an
>abstract API for constructing an OHCI DMA program.  This API would
>generate a data structure that would then be provided to the kernel,
>where the actual DMA program is installed and run.  Mac OS X implements
>an API like this for its iso support, and it works decently:
>
>http://developer.apple.com/documentation/Darwin/Reference/IOKit/IOFireWireLibIsoch/Classes/IOFireWireNuDCLPoolInterface/index.html
>
>If this approach was taken, a lot of the kernel cruft such as video1394,
>dv1394, etc. could all be moved into user space where they belong.  It
>looks like you are planning to go in this direction, and I just wanted
>to voice my support.
>  
>
vote++

>A second major shortcoming of the current API has to do with IRM
>allocation.  Right now, if a program allocates an ISO channel and
>bandwidth, and the program shuts down uncleanly, those resources will
>remain allocated unless forcibly removed later.  I'd like the kernel to
>provide these IRM allocation functions to applications, so that if the
>application dies, the kernel will make sure that the resources are freed
>on the application's behalf.
>  
>
another ++

Pieter



