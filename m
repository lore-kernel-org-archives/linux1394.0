Date: Mon, 25 Sep 2006 19:40:53 +0200 (CEST)
From: Bernhard Kaindl <bk@fsfe.org>
Subject: Re: [PATCH 0/2] ieee1394: ohci1394: save/restore IEEE 1394 state in
	suspend/resume
In-Reply-To: <tkrat.14db1dad69489909@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.64.0609251928490.12858@ffii.org>
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
	<tkrat.14db1dad69489909@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: Bernhard Kaindl <bkaindl@ffii.org>
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 24 Sep 2006, Stefan Richter wrote:

> Here comes a version of Bernhard's patch which is updated to the latest
> driver code, plus a minor cleanup of my previous patch + Bernhard's
> patch.

Thanks for carrying this on, Stefan. Personally, I do not like to
duplicate code and remove all the helpful comments at the same time,
which is why I do not like the result of these three patches from
a coding viewpoint. However, in the end I prefer having something
which works of course.

> Bernhard, you mentioned you get an oops if video1394 or dv1394 aren't
> unloaded before suspend. Does this only happen with your patch (which
> would be a regression) or does this also happen without it?

>>>From what I remember, they didn't oops before, but the
application first accessing firewre did hang.

Anyway video1394 or dv1394 were not useable on my Laptop
after resume, so striclty, it would not be a regression
for me.

Bernhard



