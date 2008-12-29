Message-ID: <27dd34e60812291228n29d317cak1a97d7bc877e24e4@mail.gmail.com>
Date: Mon, 29 Dec 2008 12:28:32 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <4959256A.9070907@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20081210223752.GU2348@ltw.loris.tv>
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
	<20081211113046.GV2348@ltw.loris.tv>
	<494113C3.4010208@s5r6.in-berlin.de>
	<20081212002137.GY2348@ltw.loris.tv>
	<27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>
	<494A03BD.7000700@s5r6.in-berlin.de>
	<27dd34e60812291103g76b15d09v3d0ac042d3b6c4ba@mail.gmail.com>
	<4959256A.9070907@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Mon, Dec 29, 2008 at 11:30 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>> On Thu, Dec 18, 2008 at 12:03 AM, Stefan Richter
>> <stefanr@s5r6.in-berlin.de> wrote:
>>> iso_init() adds iso.fd to the epoll_fd.
>>
>> and? You are saying it should work, but something is not. He said
>> polling the iso.fd does work.
>
> So, perhaps iso_init calls epoll_ctl incorrectly, or Adrian's kernel or
> libc handles epoll incorrectly, or whatever.
>
> Don't the two apps which I tested with this libraw1394 code so far,
> dvgrab and kino, exercise the very same libraw1394 code and kernel code?

Yes, but less rigorously so it seems. Neither are doing multiple
handles of iso per process, but they both do use multiple handles: one
for AV/C and one for iso.

I agree it would be nice to get additional tests of the latest
libraw1394 git trunk on some different systems. Maybe if no one has
not yet, it is simply not that important. I will release it in a
couple of days as-is if I do not hear further. I just have this latest
patch from David Moore to test. Can always make another release if a
fix for ffado does pop up.

-- 
+-DRD-+



