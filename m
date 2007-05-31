Message-ID: <465EB087.8010605@joow.be>
Date: Thu, 31 May 2007 13:24:55 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <465E7407.8010009@joow.be> <465E89EE.5050909@s5r6.in-berlin.de>
In-Reply-To: <465E89EE.5050909@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
> [...]
>> it would be nice to have some userspace control 
>> over this. In the case of FireWire audio devices you usually want the 
>> device to be the cycle master, as that eases sync a lot. The problem is 
>> that there is no definite way to force a certain node into 
>> cycle-masterness AFAIK.
> 
> The old stack's IRM code (and I guess the new stack's BM code too) just
> force the local node to become root node and thus cycle master if the
> current root node lacks cycle master capability.  The old stack allows
> to switch IRM functionality off when ieee1394 is loaded, but always
> enables cycle master capability --- and cycle master activity too, if
> the local node is root node.  (A cycle master capable node starts to act
> as cycle master only under certain conditions, as per the bus management
> rules in IEEE 1394a.)
OK, this explains some issues...

The audio devices all try to become root too, such that THEY define the 
cycle clock. I was already wondering why this didn't succeed on Linux 
(as opposed to the other os'es).

Is there a certain rationale behind forcing the OHCI card to become 
root? I don't see any advantage.

Note: I have had issues with this on other equipment that tries to 
become root too. This caused some sort of ping-pong busreset behavior 
and a completely unusable system. This was on the old stack, so 
disable_irm solved that.

> 
>> So being able to turn of the capability of the host could be a solution.
> 
> There are some ways to let userspace change this behavior.  First, what
> is it that userspace should control: cycle master capability, or cycle
> master activity?  When do we want to change behavior: when the drivers
> are loaded, or arbitrarily at run time?  How to control it: by a sysfs
> attribute, by a module load parameter (which would also be visible as
> sysfs attribute if the drivers were built modular), or via the character
> device file?
> 
> However, maybe its not really the cycle master functionality that you
> want to control but rather the IRM/BM behavior...?

I would like to be able to specify when the program starts that it 
prefers for the OCHI card NOT to be the root node. (Maybe some apps want 
it the other way around.)

I would expect that this isn't that difficult, since it seems to be 
changing the card's config and then issuing a bus reset. Probably 
preceded by a check whether there are other nodes that can provide the 
functionality that is being given up.

maybe something like:
raw1394_set_node_config(RAW1394_IRM_FORCE | RAW1394_ROOT_FORCE_NOT | 
RAW1394_BM_DONTCARE)
that can fail if either the bus would enter an invalid state (i.e. no 
root node) or another program has a conflicting config.

It could also be enough to just give up the fight for root.

Pieter

PS:
Something else slightly related to think about is how we're going to 
handle the IEC61883 plug stuff. This introduces the need for multiple 
programs to be able to access the same 1394 address space. In theory 
each plug could have it's own handler program, but that is not possible 
with the current stack (AFAIK).



