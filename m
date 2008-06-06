Message-ID: <4848EA04.5000904@s5r6.in-berlin.de>
Date: Fri, 06 Jun 2008 09:40:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewirew Dev without a copy of the 1394 Specs....grrr
References: <1212722757.3385.3.camel@home-desk>
In-Reply-To: <1212722757.3385.3.camel@home-desk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sean Bruno <sean.bruno@dsl-only.net>
Cc: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> I've been working on the FreeBSD firewire target for a while now and
> have it working with Linux, FreeBSD and OSX initiators.  Yet, Windows
> eludes me to this point.  It seems to be trying to read from the
> Configuration ROM at ffff:f0000400 and all seems to be well until it
> reads past ffff:f0000428 .

The two Linux kernel stacks read the configuration ROM in a recursive 
manner.  I.e. it may jump back and forth according to the arrangement of 
directories and descriptors.  Doing it that way it reads only those 
quadlets which actually contain data.

It should be easy to find out if OS X and Windows do this too or whether 
Windows for example simply linearly reads everything from 0x400 till 
before 0x800.

Linearly trying to read more than there is there shouldn't cause a 
failure in itself.  There have to be other circumstances which upset 
Windows enough to stop accessing the target.

Perhaps there is another issue.  Maybe with CRCs.  Try a moderately 
recent Linux initiator; the ieee1394 driver will spill a dmesg message 
if the CRCs are not in one of two known formats.

Also, look at the configuration ROM of a FireWire disk enclosure and 
then continue experimenting with a config ROM which is similarly simple 
to that one.  Or have a look at the config ROM which Oracle's Linux 
userspace SBP-2 target "Endpoint" generates; last time I checked it 
worked with Windows (XP pro sp2).

> Can someone who has the 1394 Spec tell me what is supposed to be there
> that could be causing a Windows initiator to fail an SBP target?

The range between offset 0x400 inclusive and 0x800 exclusive contains 
only the config ROM.  Note that different aspects of config ROM are 
specified by
   - IEEE 1212 (most important spec for config ROM),
   - IEEE 1394-1995 and 1394a (specifies 1394 specific contents),
   - SBP-2 (specifies SBP-2 target specific contents).

BTW, Don Anderson's FireWire book may be worth the money for the kind of 
work that you are doing.  It doesn't have much on configuration ROM though.
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/



