Message-ID: <3EA008CE.1F3D391F@st.com>
From: David Baranes <david.baranes@st.com>
Reply-To: david.baranes@st.com
MIME-Version: 1.0
Subject: Problem to mount a DVD-Rom
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 07:18:22 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

We have met a problem when trying to mount a DVD-Rom on
a Linux box. The DVDs we want to read have been recorded using "GEAR pro
DVD for Windows" and with the ISO/UDF option. We're using Linux
2.4.14_18 with the Red Hat 7.8 Distribution.

We think that this is a file system problem. We've tried to mount the
volume with the the ISO9660 option; we can  access some files of the DVD
but still, files located at the and of the DVD are not readable (the
kernel is complaining about not supporting interleaved files and file
size being 0). When we try to mount the device with the UDF option, the
process is aborted because the driver can not find the VRS. Here are the
command we have tried :

# mount -t udf  /dev/cdrom /mnt/cdrom -o bs=2048
# mount -t iso9660 /dev/cdrom /mnt/cdrom

Maybe this problem has already been experimented and possibly solved by
some of you.
We would be greatfull to get some feedback of you.

Regards
David Baranes



