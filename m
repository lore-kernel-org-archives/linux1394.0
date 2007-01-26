Message-ID: <45B98102.8030300@ampex.com>
Date: Thu, 25 Jan 2007 20:18:10 -0800
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: Re: Window XP crashes when connecting with my Linux 1394 device with
	sbp2 process running
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>	<tkrat.505706730e0fd004@s5r6.in-berlin.de>
	<45B848CC.80808@ampex.com> <45B92D7B.5070607@s5r6.in-berlin.de>
In-Reply-To: <45B92D7B.5070607@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

>Li Juen Hwang wrote:
>...
>  
>
>>    We also compiled an application on Linux which (as a target) sends
>>    SCSI response to Window on SBP2 and1394 stacks. But note that
>>    our SBP2 is user space library, not the one in Linux kernel.
>>    
>>
>
>Did you have a look at Oracle's SBP-2 target called "Endpoint"? I only
>tested it briefly last year and it seemed to work with a Win XP initiator.
>  
>

ah, "endpoint" is the application we use to respond to Window. It has it's
own libsbp2, librbc and libjconfig. I linked it with libraw1394 and 
glib-2.12.0.

>...
>  
>
>>    However, sometimes it works but not always. Window sometimes
>>    crashes with the following message read from Event Viewer.
>>
>>    .....   Source: System Error
>>    .....   Event ID: 1003
>>    Error code 1000007e, parameter1 c0000005, parameter2 ed67338f,
>>    parameter3 f24aac70, parameter4 f24aa96c
>>    
>>
>
>Hmm, I don't know what it means but it makes the impression of a
>corruption in Window's kernel space by a driver.
>
>...
>  
>
>>    We've used a 1394 bus analyzer to watch all 1394 packets but could
>>    not find any illegal packets on the wire.Window SBP2 driver seems
>>    exchanged SCSI commands with us without much problem, but
>>    then Window suddenly die.
>>    
>>
>
>Are you sure it's your target and not something else? Of course it could
>be your target, since SBP-2 targets read and write to system memory of
>the initiator and it is not clear to which extent the initiator blocks
>out-of-bound read and write requests. (The Linux initiator for example,
>i.e. the sbp2 kernel driver together with the rest of the ieee1394
>drivers, almost doesn't check anything at all.)
>  
>
but sometimes it works. i mean sometimes Window recognize our system as 
a SBP2
device and we can send data to it.

>BTW, Linux 2.6.20(-rc) has a generic SCSI target framework which should
>eliminate a lot of work if somebody wanted to write an in-kernel SBP-2
>target. The framework also supports target device servers in userspace.
>But I haven't looked into details of the framework yet.
>  
>

Thanks for the info, i'll look into that.


Li-Juen




