From: =?ISO-8859-1?Q?Ren=E9?= Fritz <rene@colorcube.de>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the Config
	ROM
Date: Fri, 12 Aug 2011 17:25:59 +0200
Message-ID: <2173149.AmF7ZcCkFc@nano>
In-Reply-To: <20110807152018.44efbff0@stein>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net

Hi Stefan

I managed to build a kernel with your patch.

Indeed the fw1 node is created now.

[  137.536407] firewire_core: phy config: card 0, new root=3Dffc1, gap_coun=
t=3D5
[  137.536649] firewire_core: skipped bus generations, destroying all nodes
[  138.030088] firewire_core: giving up on config rom for node id ffc0
[  138.030140] firewire_core: rediscovered device fw0
[  138.387360] firewire_core: created device fw1: GUID 08001f0100109e7b, S1=
00


dvgrab -noavc -card 0
Capturing worked this way and I didn't notice frame drops in a short test.

Question: Does this have any drawbacks, or can I use this method to capture?

On a short test capturing with with kdenlive (using dvgrab internally) didn=
't=20
work (as expected) but pressing the stop button in the gui made the camera=
=20
stop playing but nothing else worked. I didn't investigate this more detail=
ed.

Is it right that more work has to be done in userland to fix camera control=
 or=20
can that be done in the module?

Thanks
Ren=E9





