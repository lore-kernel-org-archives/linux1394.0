Message-ID: <404A1C27.6060401@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
In-Reply-To: <20040301202646.GG1078@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  6 11:01:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Ben Collins wrote:

...

>>>Is userspace done and ready for use?
>>
>>Not that I know of... there was talk about a libiec61883 earlier, but 
>>nothing has happened there.  Do you want a userspace replacement before 
>>removing the driver?
> 
> Definitely.

Ok, so here's a first snapshot of a userspace audio streamer, based on 
the new raw-iso api.

	http://bitplanet.net/libiec61883-0.1.0-tar.gz

I wasn't sure wether to call this libiec61883 or just libamdtp. I've 
split out the packetization and timestamp logic out so it should be 
usable for mpeg2 and dv transmission as well, but for now it's just 
audio.  Also there is no IEC61883-1 plug implementation and it is 
transmission only, but I was thinking that we could put this in 
Subversion on linux1394.org and then take it from there.

Comments?

Kristian




