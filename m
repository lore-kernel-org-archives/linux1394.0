From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: MPEG2-TS now in libiec61883
Message-Id: <20040618000407.238c190a.hugo@hugovil.com>
In-Reply-To: <40D22385.9050706@bitplanet.net>
References: <1087174089.30348.24.camel@kino.dennedy.org>
	<40D22385.9050706@bitplanet.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 21:05:04 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Dan Dennedy wrote:
> > libiec61883 continues to progress. I just committed MPEG2-TS reception
> > and transmission and improved upon the point-to-point connection
> > management procedure (my device requires it to capture). I invite 
> > (H)DTV, MicroMV, and HDV experimenters to try it out.
> > At this point, we still need someone to contribute amdtp reception
> > (should be easy, right?), 
> 

I'm already doing amdtp reception using the new raw1394 iso api, and effectively it is very simple to implement. I could have at look at implementing this in libiec61883 if you want.

Hugo.


-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



