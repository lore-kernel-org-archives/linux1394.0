Subject: Re: Problem to mount a DVD-Rom
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3EA008CE.1F3D391F@st.com>
References: <3EA008CE.1F3D391F@st.com>
Message-Id: <1050853641.24707.37.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 08:49:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: david.baranes@st.com
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On a second reading of this, I believe your suspicion is correct that
there is some compatibility problem with the filesystem, and this is not
a Linux1394 sbp2 driver or SCSI problem. DVD Video uses the UDF
filesystem whereas data discs are ISO 9660. Which are you using? I don't
have much experience with DVD Data discs, but I have been able to read a
large number of Audio CDs and mastered DVD-Videos in my sbp2 drives
under Linux with no problems. Also, I have authored several DVD-Videos
under Windows burned with Prassimi (sp?), and these were readable under
Linux--even some very full discs I converted from VHS films.

On Fri, 2003-04-18 at 10:16, David Baranes wrote:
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
> 
> Maybe this problem has already been experimented and possibly solved by
> some of you.
> We would be greatfull to get some feedback of you.
> 
> Regards
> David Baranes
> 





