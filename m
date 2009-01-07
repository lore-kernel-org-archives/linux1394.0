Message-ID: <496501A5.5050907@s5r6.in-berlin.de>
Date: Wed, 07 Jan 2009 20:25:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 00/11] firewire: cdev: proposed ABI extensions
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
In-Reply-To: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2009-01-04:
> here come updated implementations (based on Jay Fenlason's patches) or
> first implementations of the pending <linux/firewire-cdev.h> ABI
> extensions. Still not done though:
>   - Add ioctl to deallocate an isochronous context.
>   - Allow more than one isochronous context per fd.

Maybe we don't really want to do these two things.  I'll post some
thoughts about it later today.

>   - Document David Moore's OHCI timestamp change,
>     increment ABI version number accordingly.
> 
> Also, while Jay Fenlason already tested his implementations, I did not
> yet do any runtime test at all of any of the new ioctls as implemented
> in the following updates.  Nor do I have matching libraw1394 code and
> libdc1394 code yet.  I thought I post this stuff nevertheless in order
> to gather your criticism...
> 
> Therefore I feel that this is all too late to be pushed into mainline
> before 2.6.29(-rc1).  I'd like to target 2.6.30(-rc1) now instead.

Actually, *if* the current merge window turns out to be extraordinarily
wide this time, and if I manage to write some library code during the
rest of this week, I could perhaps still get it in before 2.6.29(-rc1).

As always, please somebody yell if I'm Doing It Wrong.
-- 
Stefan Richter
-=====-==--= ---= --===
http://arcgraph.de/sr/



