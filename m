Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <47446A8E.40706@s5r6.in-berlin.de>
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de> <47434DDD.3050807@redhat.com>
	<4743D47A.5030603@s5r6.in-berlin.de>
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
	<47446A8E.40706@s5r6.in-berlin.de>
Date: Thu, 22 Nov 2007 11:27:32 +0900
Message-Id: <1195698452.6452.6.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Hi Stephan, Kristian,

On Wed, 2007-11-21 at 18:27 +0100, Stefan Richter wrote:
> Kristian Høgsberg wrote:
> > We can do this in two ways: either add a new iso_receive ioctl that
> > takes the payload size and returns the iso cycle timestamps, or we can
> > just change the existing ioctl.  I think it makes more sense to just
> > add a new ioctl, even though it's probably just fedora that uses the
> > new stack at this point.
> 
> Besides, given that iso in Linux 2.6.22...2.6.24's Juju doesn't work for
> quite a lot of users (all those with VT6306, FW323, R5Cxxx, uPD728xx,
> ...IOW, OHCI 1.0 controllers) _and_ that the Juju backend hasn't been
> integrated in upstream libraw1394 yet, it would not hurt too much to
> redefine the existing ioctl in a way that isn't backwards compatible.
> However, the libdc1394 v2 release is imminent, isn't it?

Yes, we plan to (finally!) release the library on 1/1/2008. But it
doesn't really matter if juju changes in the meantime because the API of
libdc1394 will not change if juju changes (at least I hope). Besides,
it's experimental code anyway. So if something has to be changed in juju
go ahead; just post some message on the libdc list beforehand to be sure
there's no big issue.

Damien


-- 
Damien 高原 Douxchamps
Assistant Professor, Image Processing Laboratory, NAIST
http://damien.douxchamps.net/





