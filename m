Message-ID: <48FB166F.9010009@joow.be>
Date: Sun, 19 Oct 2008 13:13:51 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be> <48FB09B6.2050807@s5r6.in-berlin.de>
In-Reply-To: <48FB09B6.2050807@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> David Moore wrote:
>>> The recent conversation with Pieter has crystallized some of my opinions
>>> about the future of iso streaming in Juju.  Here is what I propose:
>>>
>>> 1. packet-per-buffer becomes the default iso receive mode for all
>>> created receive contexts.
>>>
>>> 2. A dual-buffer receive context can be explicitly created by calling
>>> the create_iso_context ioctl with a type of
>>> FW_CDEV_ISO_CONTEXT_RECEIVE_DUAL_BUFFER.  In the case that hardware does
>>> not support dual-buffer, this ioctl will fail.
>>>
>>> 3. The rest of the iso API remains basically unchanged.
>>>
>>> Rationale is as follows:
> [..cut..]
>> I definitely prefer a situation where I have control over things over 
>> one that creates hidden constraints. IOW I think this is a good idea.
> 
> Sounds all plausible to me.
> 
> I'll need to keep an eye on 
> http://bugzilla.kernel.org/show_bug.cgi?id=10936 (fw-ohci: DV reception 
> with dvgrab broken on VT630x in OHCI 1.0 mode) though.  It shouldn't 
> propagate to OHCI 1.1 VIA cards.  Maybe we will be lucky and learn how 
> to fix bug 10936 when David posts the suggested driver changes.
> 
>> I think we'll start with a packet-per-buffer port first since this is 
>> conceptually easier. Afterwards we'll improve efficiency by using 
>> dual-buffer mode. I think we'll be one of the few users of dualbuffer mode.
> 
> BTW, I was wondering if direct firewire-cdev access, alternatively to 
> going through libraw1394, would make sense in libiec61883.  In any case, 
> an IEC 61883 layer with minimal dependencies would certainly be 
> interesting for migrating FFmpeg (libavformat) from dv1394 to juju.

I wouldn't know. I do know that I plan to remove the iec61883 dependency 
from FFADO and implement the CMP stuff internally. That's the only part 
of it we use and it's a bit stupid to keep a dependency for that. If 
only to get rid of the connection warning it prints which confuses the 
users.

>  So 
> much to do, so little time...

Ah, glad I'm not the only one with that problem...

Greets,

Pieter



