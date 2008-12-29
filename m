Message-ID: <4959256A.9070907@s5r6.in-berlin.de>
Date: Mon, 29 Dec 2008 20:30:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iterating the FFADO iso handlers on Juju
References: <20081210223752.GU2348@ltw.loris.tv>	
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>	
	<20081211113046.GV2348@ltw.loris.tv>	
	<494113C3.4010208@s5r6.in-berlin.de>	
	<20081212002137.GY2348@ltw.loris.tv>	
	<27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>	
	<494A03BD.7000700@s5r6.in-berlin.de>
	<27dd34e60812291103g76b15d09v3d0ac042d3b6c4ba@mail.gmail.com>
In-Reply-To: <27dd34e60812291103g76b15d09v3d0ac042d3b6c4ba@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Dan Dennedy wrote:
> On Thu, Dec 18, 2008 at 12:03 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> iso_init() adds iso.fd to the epoll_fd.
> 
> and? You are saying it should work, but something is not. He said
> polling the iso.fd does work.

So, perhaps iso_init calls epoll_ctl incorrectly, or Adrian's kernel or
libc handles epoll incorrectly, or whatever.

Don't the two apps which I tested with this libraw1394 code so far,
dvgrab and kino, exercise the very same libraw1394 code and kernel code?
-- 
Stefan Richter
-=====-==--- ==-- ===-=
http://arcgraph.de/sr/



