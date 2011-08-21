Date: Sun, 21 Aug 2011 23:57:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] redirect Config ROM reads into the kernel's
	ROM cache
Message-ID: <20110821235726.2f38c80f@stein>
In-Reply-To: <CABBVo1npt0DGRGkVu7Rf50Jmbek4Ph25DvRqh8_S1YAi-ug+pw@mail.gmail.com>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein> <20110813152102.704c524d@stein>
	<20110813174420.34d342d8@stein>
	<CABBVo1npt0DGRGkVu7Rf50Jmbek4Ph25DvRqh8_S1YAi-ug+pw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>

On Aug 17 Dan Dennedy wrote:
> Tested and works for me.

Thanks for the review and test.  Pushed to libraw1394.git.

I'll try to follow up regarding CMP lock and FCP write
transactions during the week.
-- 
Stefan Richter
-=====-==-== =--- =-=-=
http://arcgraph.de/sr/



