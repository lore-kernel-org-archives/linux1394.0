Message-ID: <47560512.3030203@redhat.com>
Date: Tue, 04 Dec 2007 20:55:30 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<4755C9F7.6090700@s5r6.in-berlin.de>
In-Reply-To: <4755C9F7.6090700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Now I also tested coriander from CVS with libdc1394 from SVN.  The
> camera, an Unibrain Fire-i, is detected and can be controlled on all
> hosts, according to the status LED of the camera.  But
>   - x86-64 + FW323 (OHCI 1.0),
>   - i586 + VT6307 (OHCI 1.1),
>   - i586 + VT6306 (OHCI 1.0),
>   - i586 + NEC (OHCI 1.0)
> don't receive any frames.  No error messages from coriander.
> 
> Only i586 + TSB82AA2 (OHCI 1.1) works.  The display window comes up, and
> I can change sharpness and so on in the live video display.  A minor
> quirk though is that coriander displays a framerate of 0.000 all the time.

Yuk. Getting libdc1394 and coriander onto a test box was on my todo list 
for today. I did that much, but haven't had much of any success actually 
using them -- you got further than I did. With libdc1394 2.0.0-rc7 and 
coriander 2.0.0-rc5, coriander at least recognizes my camera (Apple 
iSight) and can talk to it enough to start up iso transmission, but as 
soon as I hit receive, coriander silently exits. The latest cvs 
coriander and svn libdc1394 result in an immediate segfault when I start 
up coriander. :\

I get identical results on an x86_64 box w/both a TI TSB43AB23 OHCI 1.1 
controller and an NEC OrangeLink OHCI 1.0 controller.

I've got a Unibrain Fire-i and an array of other controllers at the 
office I'll play with some tomorrow. I may have to pick Kristian's brain 
some too, I've seen both the Fire-i and iSight working on one of his 
systems...

-- 
Jarod Wilson
jwilson@redhat.com



