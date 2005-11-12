Message-ID: <43767A69.6020304@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de>
In-Reply-To: <436FB21F.5000009@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 15:28:05 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter schrieb:
> Some time ago I promised to implement support for nodes with link speed
> < phy speed as well as for 1394b nodes with phy speed <> S800.

This would be a very valuable contribution. I remember some time ago
(when I worked with 1394b nodes with phy speed=S200) I had to implement
ugly workarounds to make working with these nodes possible.

> In
> particular, ieee1394 core needs to be able to send async requests at
> other speeds then those obtained from self IDs. At the moment the core
> computes SPEED_MAP from selfIDs, and later on uses speed codes from the
> SPEED_MAP CSRs to prepare packets. I see these alternatives:
> 
> A) ieee1394 core continues to use SPEED_MAP. It overwrites the speeds
>    computed from selfIDs with the real working speed if necessary. The
>    SPEED_MAP will still be there for internal and external users to
>    read, but it will not really reflect what 1394-1995 says is to be
>    found there.
> 
> B) ieee1394 core uses a parallel internal list of working speeds. It
>    continues to provide the 1394-1995 SPEED_MAP as is.
> 
> C) ieee1394 core uses an internal list of working speeds. The SPEED_MAP
>    CSRs are not provided anymore. The new speed list is not accessible
>    from outside the core either.
> 
> (B) and (C) are fully compliant to 1394a-2000. (A) is a bit questionable
> since 1394-1995 only standardized speed map entries up to S400 and 1394a
> declared the map as obsolete.
> 
> I would prefer (C) since it shrinks code size.

>>>From the backward compatibility point of view I would prefer (A). But I
admit that it is not the cleanest solution with regard to standard
compliance.

> If we get rid of SPEED_MAP, should we announce it as a feature removal
> way ahead of time? I wouldn't think so; 1. Linux nodes never claimed bus
> manager capability yet, therefore it was pure "luck" that it provided a
> SPEED_MAP, 2. 1394a-2000 announced it for us 67 months ago. :-)

Well, I worked on software that used the speed map from user space for
several purposes. The company I developed this for does no more exist
and this software is no more maintained, therefore I do not strongly
fight for the speed map. But maybe other people also used the speed map,
I do not know.
But I think, for sure it would be a good thing to have some function in
user space (libraw1394) which tell the maximum speed that could used for
communication with some node. So if the speed map does no more exist,
there should be a possibility to access the internal list.

Manfred




