From: "Alan Perry" <alanp@snowmoose.com>
Subject: Re: AVC Descriptors 
MIME-Version: 1.0
Message-Id: <20021201033409.D015C42E7B@smtp-relay.omnis.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 30 19:35:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: fatih.yaltuk@gmx.de

From: Fatih Yaltuk <fatih.yaltuk@gmx.de>
>I want emulate an AVC CD-Player in 1394 Bus. So I have to implement AVC
>Descriptors to represent the Content of the Disc to other AVC Devices.
>Has anybody experiences in AVC Descriptors?  I want to know which
>Descritptors are mandatory and which could I ignore.
>Or an example of Descriptors structures would also be very helpful.

I have a bunch of experience dealing with descriptors.  Unfortunately.

If you want to take this discussion offline, I'd be happy to get into
the full gory details.  Here is the big picture view.

First, a caveat.  I do not know of any real product AV/C controllers
that actually deal with a AV/C CD-DA target device as such.  Zayante did
one as part of a demo for Kenwood some time ago.  I am not trying to say
"don't implement it" (one problem with AV/C is that not enough folks are
doing full device implementations).  I am just saying that, right now,
supporting AV/C Disc CD-DA has limited usefulness.

Since you know that you need descriptors for a CD-DA target, I presume
that you have access to 1394 TA documents #1998013 and #1999002.  I
actually think it is pretty clear from these documents what you need to
do.  You will need a subunit identifier descriptor and support for other
descriptors depending on the implementation profile that you select (see
Table 10-1 in 1999002).

As I said, if you have any questions on this stuff, just ask.

alan perry
alanp@snowmoose.com





