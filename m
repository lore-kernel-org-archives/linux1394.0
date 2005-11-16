From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe ieee1394 disable_irm=1"
Message-ID: <20051116172735.GA3080@localhost>
References: <20051113235642.37d64de1.akpm@osdl.org> <4378F688.5000405@s5r6.in-berlin.de> <20051115182750.GA3417@localhost> <437A4D0A.3030304@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <437A4D0A.3030304@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 16 09:28:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Wolfgang Pfeiffer <roto@gmx.net>, Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Tue, Nov 15, 2005 at 10:03:06PM +0100, Stefan Richter wrote:
> Wolfgang Pfeiffer wrote:
> >The most important first, and very short: Reverting the
> >ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
> >helps.
> 
> Hm, thanks. :-(
> 
> Could you also create an 'excessive' log with the original 2.6.14.x 
> kernel without disable_irm=1, i.e. for a failing session?

Yes:
<http://wolfgangpfeiffer.com/kern.log.2.6.14-1.untouched.txt>

The log is from the moment this "untouched" 2.6.14.1 is booted with
IRM not being disabled, as it seems:

------------------------------------
[shorty@ 17:45:57]$ more /etc/modutils/local
#options ieee1394 disable_irm=1
[shorty@ 18:00:38]$ more /etc/modprobe.d/local
#options ieee1394 disable_irm=1
[shorty@ 18:00:44]$ 
-----------------------------------------------


The SCSI disk was powered on/connected to the machine, via Firewire,
the short moment between shutting down and rebooting the system:
Result: the SCSI disk was not recognised by the system:
------------------------------------------
[shorty@ 18:04:44]$ ls /dev/
.         dvd      log    ram13    stdin   tty21  tty37  tty52    vcs
..        fb0      loop   ram14    stdout  tty22  tty38  tty53    vcs1
.static   fd       mem    ram15    tty     tty23  tty39  tty54    vcs2
.udevdb   full     mixer  ram2     tty0    tty24  tty4   tty55    vcs3
MAKEDEV   gpmctl   net    ram3     tty1    tty25  tty40  tty56    vcs4
adb       gpmdata  null   ram4     tty10   tty26  tty41  tty57    vcs5
agpgart   hda      nvram  ram5     tty11   tty27  tty42  tty58    vcs6
apm_bios  hda1     pmu    ram6     tty12   tty28  tty43  tty59    vcs7
audio     hda2     port   ram7     tty13   tty29  tty44  tty6     vcsa
bus       hda3     ppp    ram8     tty14   tty3   tty45  tty60    vcsa2
cdrom     hda4     ptmx   ram9     tty15   tty30  tty46  tty61    vcsa3
cdrw      hda5     pts    random   tty16   tty31  tty47  tty62    vcsa4
console   hdc      ram0   rtc      tty17   tty32  tty48  tty63    vcsa5
core      initctl  ram1   shm      tty18   tty33  tty49  tty7     vcsa6
disk      input    ram10  snd      tty19   tty34  tty5   tty8     vcsa7
dri       kmem     ram11  sndstat  tty2    tty35  tty50  tty9     xconsole
dsp       kmsg     ram12  stderr   tty20   tty36  tty51  urandom  zero
[shorty@ 18:05:00]$  
--------------------------------------------------


...................................................
[root@ 17:51:02]# mount
/dev/hda4 on / type ext3 (rw,errors=remount-ro,commit=0)
/dev/hda5 on /home type ext3 (rw,commit=0)
proc on /proc type proc (rw)
sysfs on /sys type sysfs (rw)
devpts on /dev/pts type devpts (rw,gid=5,mode=620)
tmpfs on /dev/shm type tmpfs (rw)
usbfs on /proc/bus/usb type usbfs (rw)
tmpfs on /dev type tmpfs (rw,size=10M,mode=0755)
[root@ 18:05:32]#
...............................................


Just to be sure: In the already running system I disconnected the SCSI
disk from the system completely (i.e. I pulled the FW plug on the SCSI
disk), replugged it again to the notebook, powered it on, and again it
was not recognised by the system.

Here's the kern.log from this latter moment where I plugged in again
the disk in the already running system:
<http://wolfgangpfeiffer.com/kern.log.2.6.14-1.untouched.system.already.running.txt> 



Some compile details:

If everything went as planned I compiled a "untouched" 2.6.14.1 kernel
as provided by kernel-org. That is I applied
ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch
again and removed (just to be sure) Benjamin Herrenschmidt's usb.diff
that I called benh.nov.8.sleep.diff: The latter (and probably more of
that email) should also be on
<http://lists.debian.org/debian-powerpc/2005/11/msg00215.html>:

$ patch -p1 < ../../patches-kernel/ieee1394-reorder-activities-after-bus-reset-fixes-device-detection.patch 
patching file drivers/ieee1394/nodemgr.c

$ patch -p1 -R < ../../../../downloads/ben-patches/benh.nov.8.sleep.diff 
patching file drivers/usb/core/hcd-pci.c
patching file drivers/usb/core/hcd.c
patching file drivers/usb/core/hcd.h
patching file drivers/usb/host/ehci-hcd.c
patching file drivers/usb/host/ehci-q.c
patching file drivers/usb/host/ehci-sched.c
patching file drivers/usb/host/ohci-hcd.c
patching file drivers/usb/host/ohci-hub.c
patching file drivers/usb/host/ohci-pci.c
patching file drivers/usb/host/uhci-hcd.c
[shorty@ 14:42:00]$ 


--------------------------------------


Compiling:
---------------------------------------------
time MAKEFLAGS="CC=gcc-4.0"  fakeroot make-kpkg --append-to-version=-untouched --revision 20051115 kernel_image

[ .. ]

test ! -f System.map ||  chmod 644                             \
                        debian/tmp-image/boot/System.map-2.6.14.1-untouched;
# For LKCD enabled kernels
test ! -f Kerntypes ||  cp Kerntypes                                   \
                        debian/tmp-image/boot/Kerntypes-2.6.14.1-untouched
test ! -f Kerntypes ||  chmod 644                                      \
                        debian/tmp-image/boot/Kerntypes-2.6.14.1-untouched
dpkg-gencontrol -DArchitecture=powerpc -isp                   \
                        -pkernel-image-2.6.14.1-untouched -Pdebian/tmp-image/
chmod -R og=rX debian/tmp-image
chown -R root:root debian/tmp-image
dpkg --build debian/tmp-image ..
dpkg-deb: building package `kernel-image-2.6.14.1-untouched' in `../kernel-image-2.6.14.1-untouched_20051116_powerpc.deb'.
rm -f -r debian/tmp-image
echo done >  stamp-image
make[1]: Leaving directory `/home/shorty/sources.2.6/kernel-org-source/linux-2.6.14/linux-2.6.11'

real    41m36.989s
user    34m45.993s
sys     3m33.231s
--------------------------------------------------

dpkg -i /[ .... ]/kernel-image-2.6.14.1-untouched_20051116_powerpc.deb


HTH

Best Regards
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



