Message-ID: <476D9026.5090704@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 23:31:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Bug fixes for packet-per-buffer support
References: <1198095998.2797.40.camel@pisces.mit.edu>
	<476D20CD.1030807@s5r6.in-berlin.de>
In-Reply-To: <476D20CD.1030807@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> David Moore wrote:
>> Stefan, with this patch, I'm hoping that libdc1394 will work with all
>> your OHCI 1.0 controllers now.
> 
> Seems to work fine with coriander on the FW323.

Also works with my OHCI 1.0 OrangeLink card (with some NEC controller)
with dvgrab and with coriander.  Coriander takes few moments to find the
start of the frames, i.e. the image comes up wrapped at first, then it
scrolls up until it sits right.

The VT6306 card still stops capturing after a few frames with dvgrab as
well with coriander.

Will commit to linux1394-2.6.git shortly.  Thanks.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



