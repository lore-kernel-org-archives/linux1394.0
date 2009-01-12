Message-ID: <496AF7BB.6090402@s5r6.in-berlin.de>
Date: Mon, 12 Jan 2009 08:56:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 0/3] Update to 2.6.30 kernel features
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
	<27dd34e60901111831r629379d3pb15f6398edceaa82@mail.gmail.com>
In-Reply-To: <27dd34e60901111831r629379d3pb15f6398edceaa82@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Sun, Jan 11, 2009 at 1:43 PM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> Coming in follow-ups:
>>
>> Stefan Richter (3):
>>      Use new broadcast request ioctl
>>      Use new iso resource allocation ioctls
>>      Iso reception: Use packet timestamps in juju ABI v2
> 
> I am going to release the new version including your two prior patches
> prior to merging these in trunk.

Right; while these last three shouldn't break anything, they aren't
exactly targeted to an imminent release.  It also can't hurt to sit back
and watch whether the driver ABI extensions prove themselves in
libdc1394 prerelease code.
-- 
Stefan Richter
-=====-==--= ---= -==--
http://arcgraph.de/sr/



