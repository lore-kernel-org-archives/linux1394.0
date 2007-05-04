Message-ID: <463B22BB.8080506@s5r6.in-berlin.de>
Date: Fri, 04 May 2007 14:10:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de> <463B172C.5030705@joow.be>
In-Reply-To: <463B172C.5030705@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Pieter Palmers wrote:
> Stefan Richter wrote:
[libraw1394]
>> I believe the only missing feature with a potentially bigger user base
>> is the new cycle timer feature from Pieter Palmers.  The rest, including
>> config ROM manipulation, are more esoteric features.
> Needless to mention that the lack of the cycle timer function is a show 
> stopper for us.

Both the kernel part and the library part of your feature addition
should be easy to duplicate in Juju and libraw1394's Juju part.  I'll do
that unless somebody else is faster.

[...]
>> As a side note, support of libraw1394's old iso API is scheduled to be
>> dropped from Linux 2.6.23 onwards unless something earthshaking happens;
>> regardless of the existence of Juju.
> 
> For our application the current ISO api is suboptimal,

But you are using the newer rawiso API, not the deprecated 1st
generation iso API, right?

> and the one presented by the Juju kernel stack looks a lot better:
> * separate header & data buffer instead of packet callbacks
> * more efficient and predictable buffering as we can operate directly oo 
> the OHCI BMA buffer instead of having intermediate buffering at the 
> audio and 1394 level. We could convert the data directly from the audio 
> application's buffer into the OHCI DMA buffer. Now we need intermediate 
> buffering to serve the callbacks. The buffer sizes we are dealing with 
> can go as low as 32 audio frames, being 4 ISO packets.
> 
> What are the plans for alternative access methods through libraw?
> 
> Note that I'm not intending to port our code over to the new stack just 
> yet. For the moment we'll keep on using libraw1394. It's just for future 
> planning that I would like to know the plans.

Of course the jujufied libraw1394 alone doesn't cut it WRT exposing
Juju's enhancements.  One or another application developer might be
tempted to implement direct access to fw-core's character devices, but
for sake of ABI evolution and code sharing, a Juju-specific lowlevel
library is certainly warranted.  Could be an own library or an addition
to libraw1394. --- Well, talk is easy, but as far as I am concerned, I
won't be joining library development anytime soon.  I am by far too out
of touch with these things.

Pieter, thanks for the input,
-- 
Stefan Richter
-=====-=-=== -=-= --=--
http://arcgraph.de/sr/



