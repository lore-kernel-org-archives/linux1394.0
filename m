Message-ID: <45183D53.8010302@s5r6.in-berlin.de>
Date: Mon, 25 Sep 2006 22:34:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/2] ieee1394: ohci1394: save/restore IEEE 1394 state
	in suspend/resume
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
	<tkrat.14db1dad69489909@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0609251928490.12858@ffii.org>
In-Reply-To: <Pine.LNX.4.64.0609251928490.12858@ffii.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@fsfe.org>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Kaindl wrote:
> Thanks for carrying this on, Stefan. Personally, I do not like to
> duplicate code and remove all the helpful comments at the same time,
> which is why I do not like the result of these three patches from
> a coding viewpoint. However, in the end I prefer having something
> which works of course.

Once the functionality is settled, common code could be factored out. I
just wanted to get something out for testing which is known to work at
least partially. I didn't consider this the end of the work. :-)

(...video1394, dv1394...)
> From what I remember, they didn't oops before, but the
> application first accessing firewre did hang.
...

Next step for me is to reactivate my old notebook and see if it is
sensibly usable for kernel debugging...
-- 
Stefan Richter
-=====-=-==- =--= ==--=
http://arcgraph.de/sr/



