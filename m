From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: just found the async write bug
Message-ID: <002201c27f61$cec00080$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <1035855297.7526.52.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 07:48:04 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Dan Dennedy' <dan@dennedy.org>
Cc: 'linux1394-devel' <linux1394-devel@lists.sourceforge.net>

Dan,
   It is a marathon. I've been running along with people here for over three
years now with known bus reset problems and no known solution. I can
understand that it's not fun for some developer to dig into this stuff. I
don't know why you'd suggest I think it's a sprint?

   I completely agree that the open nature of Linux software, and the great
intentions of it developers, have led to some great examples of operation. I
think 1394 is to be included in that. We've made great progress. None the
less, it's important to be honest about the weak points along with the
strong points. I'm on three other projects right now where the developers
are saying "Yes, I know there's a problem with the software we're using
today, but I just want to develop these new features for me to play with. I
promise I'll get to around to looking at your crash someday."

   I have reported for literally, yes literally, a year now on repeated
problems with hot plugging certain devices. These devices work in Windows.
They don't work in Linux. I don't know why you'd suggest I think it's a
sprint?

Mark



-----Original Message-----
From: Dan Dennedy [mailto:dan@dennedy.org]
Sent: Monday, October 28, 2002 5:35 PM
To: Mark Knecht
Cc: 'linux1394-devel'
Subject: RE: just found the async write bug


On Mon, 2002-10-28 at 19:07, Mark Knecht wrote:
>
> Answer on testing - "No, because no one gets paid and no one wants to do
> it." This is a really big problem all though Linux development circles.
It's
> a really big problem...
>
Companies also vary in their level of testing and quality assurance due
to financial and time constraints. Sure, a formal test procedure would
help, but it's not the end-all, be-all of software quality assurance. In
my experience, there are too many states and complexity to be covered by
the test cases, and many things fall through the cracks. The
community-driven aspect of Free and open software models is what drives
its quality, and there are plenty of examples of stability, security,
and feature richness in mature open source projects including the Linux
kernel, apache, bind, sendmail, bsd tcp/ip, etc. Free Software
developers might have financial (and attitude) constraints, but we have
community and time on our side. Many companies can only dream of this
level of community involvemnt. Meanwhile, Free Software development is a
marathon, not a sprint!

+-DRD-+






