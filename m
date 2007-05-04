Message-ID: <463B559C.9010809@ai.sri.com>
Date: Fri, 04 May 2007 08:47:40 -0700
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de>
In-Reply-To: <463B0056.7080306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Many folks use video1394 in their research as direct and easy access to 
uncompressed video from FW cameras.  The question is, are all of 
video1394's features now handled by libdc1394?

Cheers --Kurt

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
> 
> We need to find ways to get jujufied libraw1394s into users' hands.
> 
> As a side note, support of libraw1394's old iso API is scheduled to be
> dropped from Linux 2.6.23 onwards unless something earthshaking happens;
> regardless of the existence of Juju.
> 
> 
> 2) accommodate video1394 users
> 
> Kristian did a libdc1394 port and it has been picked up by Damien.
> 
> What else is needed by video1394 users?  I believe direct access of
> video1394 is only done in unpublished in-house applications which can
> either stick with the old stack based on long-term supported distributor
> kernels or Adrian Bunk's kernel, or could port to Juju if they like
> Juju's new features.
> 
> 
> 3) accommodate dv1394 users
> 
> 3.a) implement and submit an input module for ffmpeg, either for rawiso
> via libraw1394 or directly for Juju
> (out of my league for the time being)
> 
> 3.b) offer something which comes close in ease of installation and use
> to "cat /dev/dv1394/0 > homevideo.dv"
> (ditto)
> 
> The latter isn't necessary if dvgrab2's library dependencies can be
> tolerated and if dvgrab2 works similarly reliable as cat /dev/dv1394/0.
> (I have no own experience in these matters.)
> 
> 
> 4) implement fw-ip, an eth1394 counterpart
> 
> I'll try to do that but I don't know how long it will take.  I'm a
> newbie to networking low-level business.
> 
> 
> 5) accomodate sbp2 users
> 
> Add multi LU support (shouldn't be that hard) and nonexclusive logins
> (even easier).
> 
> 
> BTW, if Juju didn't exist, this "driver stack To-Do items" list would
> look very different and would contain some really hard nuts to crack.
> (Have a look at bugzilla.kernel.org for an impression of some symptoms
> of the problems.)  Therefore thanks to Kristian.



