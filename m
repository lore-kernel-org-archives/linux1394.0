Subject: Re: libraw1394 branches
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1035408874.13377.14.camel@kino.dennedy.org>
References: <1035408874.13377.14.camel@kino.dennedy.org>
Message-Id: <1035411749.16188.43.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 15:29:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-10-23 at 17:34, Dan Dennedy wrote:
> I merged the weihs branch of libraw1394 into trunk and created a new
> branch of libraw1394 for rawiso. Let me know if you run into problems. 
> 
> BTW, I noted that Manfred Weihs modified Makefile.am to distribute
> kernel-raw1394.h upon installation. This is probably a good idea for
> apps that want to bypass libraw for some reason, and we don't have a
> better distribution mechanism at the moment. This is similar to the
> arrangement where libdv distributes the dv1394.h header. Any issues?
> 
> +-DRD-+

Before you go and grab these changes and start accusing them of breaking
something, please update ieee1394 from Subversion and test thoroughly
with that version using the existing, reliable libraw1394 or even the
old weihs-branch libraw1394. I have noticed over the past week or so,
that a recent Subversion update has broken a lot of my applications. I
believe it is somewhere under raw1394_write(), but I have not had the
chance yet to really dig in and debug it. Instead, to continue work for
a paying project with a deadline, I have had to use old revs, and
updated my working svn copy a few times since then to see if anything
improved.

Here is what I noticed:
* sbp2 works
* iso receive works through libraw1394
* avc control commands (raw1394_write) are not working whereas avc
timecode does, which expects an fcp response after the command has been
sent. This one is strange.
* address range mapping handlers are failing.
* libdc1394 and applications fail to initialise and start iso
transmission. Here is an interesting point... when I thereafter switch
to a known stable rev (at least for me) like the weihs branch just prior
to merging and startup an app like Coriander, then the camera settings
are all wrong and the picture is completely dark and un-saturated. I
have to go in and touch every setting to make it operate. So, I think
the raw1394_writes are hitting the wrong registers or not sending their
data properly causing everything to "zero-out."

I will debug deeper as soon as I find time, but maybe someone will beat
me to it!





