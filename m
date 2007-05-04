Message-ID: <463B172C.5030705@joow.be>
Date: Fri, 04 May 2007 13:21:16 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de>
In-Reply-To: <463B0056.7080306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8?= =?ISO-8859-1?Q?gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Stefan Richter wrote:
> I wanted to call this post "Juju To-Do items" at first, but this list is
> rather about what has to be done to pull the mainline stack out of
> production, not exactly about how to put Juju (the new alternative
> stack) into production.
> 
> In no particular order:
> 
> 
> 1) libraw1394 compatibility with Juju
> mostly done (by Kristian)
> 
> One of the missing features is manipulation of the configuration ROM but
> that part of the API should be replaced by a saner one.
> I believe the only missing feature with a potentially bigger user base
> is the new cycle timer feature from Pieter Palmers.  The rest, including
> config ROM manipulation, are more esoteric features.
Needless to mention that the lack of the cycle timer function is a show 
stopper for us.

> 
> We need to find ways to get jujufied libraw1394s into users' hands.
> 
> As a side note, support of libraw1394's old iso API is scheduled to be
> dropped from Linux 2.6.23 onwards unless something earthshaking happens;
> regardless of the existence of Juju.

For our application the current ISO api is suboptimal, and the one 
presented by the Juju kernel stack looks a lot better:
* separate header & data buffer instead of packet callbacks
* more efficient and predictable buffering as we can operate directly oo 
the OHCI BMA buffer instead of having intermediate buffering at the 
audio and 1394 level. We could convert the data directly from the audio 
application's buffer into the OHCI DMA buffer. Now we need intermediate 
buffering to serve the callbacks. The buffer sizes we are dealing with 
can go as low as 32 audio frames, being 4 ISO packets.

What are the plans for alternative access methods through libraw?

Note that I'm not intending to port our code over to the new stack just 
yet. For the moment we'll keep on using libraw1394. It's just for future 
planning that I would like to know the plans.

Greets,

Pieter Palmers





