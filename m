Subject: Re: Problem to mount a DVD-Rom
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030418144305.GM2528@phunnypharm.org>
References: <3EA008CE.1F3D391F@st.com>
	 <20030418144305.GM2528@phunnypharm.org>
Message-Id: <1050851943.24706.30.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 08:21:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: David Baranes <david.baranes@st.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I just want to second this verification that it works rather well for me
too. For the past months, I have been working with a Pioneer DVD-RW, HP
DVD+RW, a Powerfile 200 DVD-ROM jukebox, and a HDD, all firewire sbp2
devices, often connected simultaneously across 2 OHCI adapters often
with video cameras and converters being plugged in and used as well.

BTW, for burning I recommend dvd+rw-tools
http://fy.chalmers.se/~appro/linux/DVD+RW/
because it transparantly works with both DVD + and - drives and nicely
integrates with mkisofs for DVD data or Video discs. Cdrecord-ProDVD
works rather well, but the Free cdrecord requires an unsupported patch
or the controversial dvdrecord fork--all of which do not work with plus
drives. However, I still have to use cdrecord to burn CD data discs in a
DVD burner. Also, I prefer cdrdao for burning CD Audio discs. So, there
is not a simple elegant solution yet for DVD burners IMHO.

On Fri, 2003-04-18 at 10:43, Ben Collins wrote:
> On Fri, Apr 18, 2003 at 04:16:46PM +0200, David Baranes wrote:
> > Hello,
> > 
> > We have met a problem when trying to mount a DVD-Rom on
> > a Linux box. The DVDs we want to read have been recorded using "GEAR pro
> > DVD for Windows" and with the ISO/UDF option. We're using Linux
> > 2.4.14_18 with the Red Hat 7.8 Distribution.
> > 
> > We think that this is a file system problem. We've tried to mount the
> > volume with the the ISO9660 option; we can  access some files of the DVD
> > but still, files located at the and of the DVD are not readable (the
> > kernel is complaining about not supporting interleaved files and file
> > size being 0). When we try to mount the device with the UDF option, the
> > process is aborted because the driver can not find the VRS. Here are the
> > command we have tried :
> > 
> > # mount -t udf  /dev/cdrom /mnt/cdrom -o bs=2048
> > # mount -t iso9660 /dev/cdrom /mnt/cdrom
> 
> I've recorded lots of DVD's on linux using iso9660 and ufs, and mounted
> them with no problems (and played them on a variety of DVD players).
> 
> I've also created many DVD's using Toast/DVD Pro for MacOS X and a half
> dozen different programs on win2k, and been able to mount and view them
> with no problems on Linux.
> 
> This is all using an Sony DVD RW DRU-500A in a Firewire enclosure.
> 
> So I suspect your problem is the program you are using to create the DVD
> filesystem. I suggest using something else, or figure out what exactly
> Gear is doing wrong.




