Message-ID: <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
Subject: Re: multiple cameras on firewire
From: <dan@dennedy.org>
In-Reply-To: <ckjjlq$kk6$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 09:29:09 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: m.evans@rdg.ac.uk
Cc: linux1394-devel@lists.sourceforge.net

> Is is possible to connect multiple cameras on firewire? My computer has
> two connections, I have two cameras, and I'd like to start exploring
> some work with stereo, so being able to connect two cameras would be
> useful.
>
> I can currently use one with the software I've written to date (based
> off of code written by a previous member of our research group), but
> now want to tweak that to make use of more than one camera. I've seen
> one suggestion that I need to change the channel that the camera uses,
> if this is the case, how does one go about doing this?

get libavc1394 from CVS, run test/plugreport and send the result here. If
so, I can point you to maybe some minor mods to make in test/plugctl.c to
instruct the device.
> If it's of any consequence, the cameras are Canon MV1 mini-DV
> camcorders with DV out across firewire. Connecting one was easy enough,
> but I'm not clear on how to connect two, hence this post.
>
There seems to be growing interest in this with respect to DV cameras
because I respond to this a fair amount on the forums at the Linux DV
site:http://kino.schirmacher.de/dcforum/dcforum?az=show_topic&forum=102&topic_id=914&mesg_id=914&page=
A couple of cameras I tried did not permit it, but I have not heard from
others regarding their cameras. OTOH, I know most analog-DV converter
boxes do support it!





