Message-ID: <465ED0AA.5020901@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 15:42:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <465E7407.8010009@joow.be> <465E89EE.5050909@s5r6.in-berlin.de>
	<465EB087.8010605@joow.be>
In-Reply-To: <465EB087.8010605@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>> The old stack's IRM code (and I guess the new stack's BM code too) just
>> force the local node to become root node and thus cycle master if the
>> current root node lacks cycle master capability.

...and, I should add, if the current IRM is found not to be 1394a-2000
compliant.  This behavior in itself is what 1394a-2000 mandates, however
it seems that other OSs are not as strict as Linux-ieee1394, and that
our test of the remote IRM is too simplistic (or maybe buggy; haven't
looked into it in detail lately).

[...]
> OK, this explains some issues...
> 
> The audio devices all try to become root too, such that THEY define the 
> cycle clock. I was already wondering why this didn't succeed on Linux 
> (as opposed to the other os'es).
> 
> Is there a certain rationale behind forcing the OHCI card to become 
> root? I don't see any advantage.

As mentioned above, there are two reasons:
  - To get a CMC root node.  We know that the local node is CMC,
    therefore we simply force the local node to become root and
    hence CM.
  - To enforce a 1394a-2000 compliant IRM.  We know that the local
    node's IRM implementation is 1394a-2000 compliant (well, almost),
    therefore we simply force the local node to become root and hence
    IRM.

> Note: I have had issues with this on other equipment that tries to 
> become root too. This caused some sort of ping-pong busreset behavior 
> and a completely unusable system. This was on the old stack, so 
> disable_irm solved that.

I recently added a related bug as
http://bugzilla.kernel.org/show_bug.cgi?id=8403 , prompted by a
conversation I had about eth1394 related issues.  I think our test of
the remote IRM (and perhaps the test of the remote cycle master too) is
too pessimistic.

[...]
>> However, maybe its not really the cycle master functionality that you
>> want to control but rather the IRM/BM behavior...?
> 
> I would like to be able to specify when the program starts that it 
> prefers for the OCHI card NOT to be the root node. (Maybe some apps want 
> it the other way around.)

So, an actual motivation is that audio devices should be given the
opportunity to become cycle master, right?

> I would expect that this isn't that difficult, since it seems to be 
> changing the card's config and then issuing a bus reset. Probably 
> preceded by a check whether there are other nodes that can provide the 
> functionality that is being given up.
> 
> maybe something like:
> raw1394_set_node_config(RAW1394_IRM_FORCE | RAW1394_ROOT_FORCE_NOT | 
> RAW1394_BM_DONTCARE)
> that can fail if either the bus would enter an invalid state (i.e. no 
> root node) or another program has a conflicting config.
> 
> It could also be enough to just give up the fight for root.
> 
> Pieter

What you can do already is
  - load ieee1394 with disable_irm=1 (cannot be changed at driver's
    runtime, at least not as currently implemented),
  - then run a limited IRM/BM implementation in userspace.
Could be that the IRM's channels and bandwidth registers won't work
then; I'm not sure.

The userspace program can however examine selfIDs via the local node's
topology map, can look at bus info blocks of all nodes, can send phy
packets with the force-root flag set (if I'm not mistaken), and can
issue bus resets.

> PS:
> Something else slightly related to think about is how we're going to 
> handle the IEC61883 plug stuff. This introduces the need for multiple 
> programs to be able to access the same 1394 address space. In theory 
> each plug could have it's own handler program, but that is not possible 
> with the current stack (AFAIK).

Yes, currently there can be only one handler per address range,
registered by an in-kernel driver or by a raw1394 client.  It doesn't
seem so easy to lift that limitation.  For instance, there has to be a
rule how the response subaction will be generated.
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



