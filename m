Message-ID: <3F4BC698.8050900@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: csr1212 and updating the config rom from user space
References: <1059500775.6711.1347.camel@stevek.acms.com>	 <3F46333C.7000908@ict.tuwien.ac.at>	 <1061575677.6662.221.camel@stevek.acms.com>	 <3F4A3445.9090300@ict.tuwien.ac.at> <1061920363.6662.574.camel@stevek.acms.com>
In-Reply-To: <1061920363.6662.574.camel@stevek.acms.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 26 13:50:30 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> My original thought was to just attach user space sub-trees directly to
> the kernel's ConfigROM tree.  The problem is converting all the user
> space pointers and kernel space pointers and making the entire tree
> visible to user space would have been quite a mess at best.

Ack.

>>I am not sure, if we could find other exceptions. The main question is: 
>>If a device has some feature, let's assume printer capabilities. And 
>>let's assume there are two different protocols (software interfaces) to 
>>control a printer via IEEE 1394. If somebody writes a user space 
>>application to control the printer, will there be one application 
>>supporting both protocols or will there be two programs, one supporting 
>>protocol A and one supporting protocol B.
>>I think, it could be possible, that one application (supporting protocol 
>>A) starts. I t will look for a printer instance directory. It will not 
>>find one and add a new printer instance directory containing a unit 
>>dirctory for protocol A. Then the second application is started. It will 
>>find the instance directory and try to add a unit directory for protocol B.
>>I think, it is reasonable to have two separate programs. An analogue 
>>example: To export file systems over TCP networks we have several 
>>separate servers: smbd, nfsd etc. There is no single fs-over-tcp-daemon. 
>>So the situation here might be similar. 
> 
> 
> Good point.  Definitely food for thought.  If an interface were to be
> created that would allow a program/module to add a unit directory to an
> instance directory created by a different program/module.  How would the
> program/module adding a unit directory select an instance directory if
> there were multiple instances of a given functionality?

I do not know. Probably the first one it finds?

Manfred




