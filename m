Message-ID: <441B3F37.8000406@mailcan.com>
From: Leon Woestenberg <leonw@mailcan.com>
MIME-Version: 1.0
Subject: Re: hotplug support for SCSI disks
References: <1142598225.25906.256865850@webmail.messagingengine.com> <441B1388.20704@s5r6.in-berlin.de>
In-Reply-To: <441B1388.20704@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 15:00:02 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

thanks for your elaborate explanation, and follow-up on linux-scsi. I 
should have gone there myself as well.

I will try to understand what you have written about the references to 
the upper layer objects by following the calls, although this needs some 
of my time next week at first.

Stefan Richter wrote:
> Leon Woestenberg wrote:
>> we are working on 2.6.15 hotplug support for SCSI disks (but outside
>> IEEE1394 context) for a Marvell SATA controller
>
>> We are using the udev userspace daemon.
>
> I am personally running a setup with static device files and cannot 
> comment on udev. While I am not sure if udev may be involved in having 
> a reference on a device sticking around, I rather think that the cause 
> for the device enumeration problem you are facing sits in the kernel.
Yes, that is what we currently are quite sure of as well, although we 
have not yet drawn out the complete code path.
>
>> Does anyone have a clue where we should be seeking in the kernel sources
>> for this behaviour?
>
> You should inspect your code (and layers with which it interacts) 
> where references on one or another kind of device structure may be held.

With kind regards,

Leon Woestenberg.



