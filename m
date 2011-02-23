Date: Wed, 23 Feb 2011 21:59:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110223215936.3f3125ed@stein>
In-Reply-To: <4D5E26E1.1030303@ladisch.de>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com> <4D5BA35D.4070702@ladisch.de>
	<20110217215034.GW17349@redhat.com> <4D5E26E1.1030303@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 18 Clemens Ladisch wrote:
> Stefan, could you check that these commands also work with the LaCie
> speakers?
> 
> get minimum volume: 0108b881010202000202ffff

response: 000: 0c 08 b8 81 01 02 02 00 02 02 d2 ee             ............

> get maximum volume: 0108b881010302000202ffff

response: 000: 0c 08 b8 81 01 03 02 00 02 02 00 00             ............

> get volume:         0108b881011002010202ffff

response: 000: 0c 08 b8 81 01 10 02 01 02 02 f3 bf             ............

(after the speakers were just plugged in and your v4 driver bound)

>                     0108b881011002020202ffff

response: 000: 0c 08 b8 81 01 10 02 02 02 02 f3 bf             ............

> set volume:         0008b881011002010202xxxx (useful: about d000..e000)

0008b8810110020102020000 switches both speakers
0008b881011002010202d2ee makes that speaker silent.

Other values cause different volumes.  I could not recognize any
relationship between numeric values and their effects.  If there
is any, then it is not monotonous.

>                     0008b881011002020202xxxx

Same effect as 0008b881011002010202xxxx.

The only difference between these two is that the the "get volume"
response is separate.

> get mute:           0108b881011002000101ff
> set mute:           0008b881011002000101xx (70 mute, 60 unmute)

These work.
-- 
Stefan Richter
-=====-==-== --=- =-===
http://arcgraph.de/sr/



