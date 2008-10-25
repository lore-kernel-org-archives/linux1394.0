Message-ID: <4902DB72.7080501@s5r6.in-berlin.de>
Date: Sat, 25 Oct 2008 10:40:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be>	 <48FB09B6.2050807@s5r6.in-berlin.de>
	<27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
In-Reply-To: <27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Dan Dennedy wrote:
> On Sun, Oct 19, 2008 at 3:19 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> BTW, I was wondering if direct firewire-cdev access, alternatively to
>> going through libraw1394, would make sense in libiec61883.  In any case,
>> an IEC 61883 layer with minimal dependencies would certainly be
>> interesting for migrating FFmpeg (libavformat) from dv1394 to juju.  So
>> much to do, so little time...
> 
> Even more interesting is a kernel module for IEC 61883 so that DV and
> MPEG-2 can be supplied through V4L2., There are already other devices
> supplying these formats through V4L2, may as well unify the interface.

Sounds plausible.  There are some 61883 bits bound to go into the kernel 
anyway due to the FireDTV DVB driver, some of them generic.

What could & should be the scope of such a driver?  (mini)DV and HDV 
camcorders and tape decks, analogue TV set top boxes, and TV sets?

DV and MPEG-2-TS both have audio embedded in the stream, so that we 
would only have to expose a V4L2 interface but not an ALSA interface, right?

Now I'm wondering, why wasn't dv1394 written as a V4L driver in the 
first place?  Wasn't V4L ready for such purposes back then?  Or not as 
widely supported by userland?  The special-purpose dfg1394 driver a.k.a. 
video-2-1394 (now obsolete) actually already used V4L2.

BTW, I just noticed that there is a userspace DV--V4L bridge based on 
libiec61883, http://dv4l.berlios.de/.  Of course there are some strings 
attached to this approach.
-- 
Stefan Richter
-=====-==--- =-=- ==--=
http://arcgraph.de/sr/



