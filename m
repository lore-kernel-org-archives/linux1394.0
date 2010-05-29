Message-ID: <4C017477.8000008@s5r6.in-berlin.de>
Date: Sat, 29 May 2010 22:09:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Kino and dvgrab not working with camcorder, firewire appears
	to be 	broken
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
In-Reply-To: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "H. S." <hs.samix@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

H. S. wrote:
> I see that firewire is now handled differently in the kernel and that
> /dev/fw? devices are formed instead of /dev/raw1394. Since Kino demands
> the latter, I have created a symbolic link /dev/raw1394 to /dev/fw0 (or
> fw1, as the case may be).

I'll respond on linux1394-user.  Just a note for the record:  Linking or
renaming a /dev/fw* to /dev/raw1394 won't bring anything.  The way that
ioctl, read, mmap are used with /dev/fw* is entirely different from the
way that write, ioctl, read, mmap are used with /dev/raw1394. libraw1394
implements both ways, fully transparently to applications and
higher-level libraries.
-- 
Stefan Richter
-=====-==-=- -=-= ===-=
http://arcgraph.de/sr/



