From: Ben Collins <bcollins@debian.org>
Subject: Re: Problem to mount a DVD-Rom
Message-ID: <20030418144305.GM2528@phunnypharm.org>
References: <3EA008CE.1F3D391F@st.com>
Mime-Version: 1.0
In-Reply-To: <3EA008CE.1F3D391F@st.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 07:53:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Baranes <david.baranes@st.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 18, 2003 at 04:16:46PM +0200, David Baranes wrote:
> Hello,
> 
> We have met a problem when trying to mount a DVD-Rom on
> a Linux box. The DVDs we want to read have been recorded using "GEAR pro
> DVD for Windows" and with the ISO/UDF option. We're using Linux
> 2.4.14_18 with the Red Hat 7.8 Distribution.
> 
> We think that this is a file system problem. We've tried to mount the
> volume with the the ISO9660 option; we can  access some files of the DVD
> but still, files located at the and of the DVD are not readable (the
> kernel is complaining about not supporting interleaved files and file
> size being 0). When we try to mount the device with the UDF option, the
> process is aborted because the driver can not find the VRS. Here are the
> command we have tried :
> 
> # mount -t udf  /dev/cdrom /mnt/cdrom -o bs=2048
> # mount -t iso9660 /dev/cdrom /mnt/cdrom

I've recorded lots of DVD's on linux using iso9660 and ufs, and mounted
them with no problems (and played them on a variety of DVD players).

I've also created many DVD's using Toast/DVD Pro for MacOS X and a half
dozen different programs on win2k, and been able to mount and view them
with no problems on Linux.

This is all using an Sony DVD RW DRU-500A in a Firewire enclosure.

So I suspect your problem is the program you are using to create the DVD
filesystem. I suggest using something else, or figure out what exactly
Gear is doing wrong.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



