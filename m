Message-ID: <XFMail.20030501143816.balazs.konya@quark.lu.se>
MIME-Version: 1.0
From: Balazs Konya <balazs.konya@quark.lu.se>
Subject: ohci1394_1: Transmit DMA FIFO ctx=0 is full
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 05:39:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I am trying to set up an external raid of 6 250GB Maxtor disks via ieee1394.

If I connect the six disks to the same firewire card and 
the raid begins the synchronization  the log gets filled with 

--
Apr 30 04:02:42 hathi kernel: ohci1394_1: Transmit DMA FIFO ctx=0 is full...
waiting
Apr 30 04:03:52 hathi last message repeated 12 times
Apr 30 04:05:18 hathi last message repeated 6 times
--

the ohci info:
$cat /proc/scsi/sbp2_1/2
Host scsi2             : SBP-2 IEEE-1394 (ohci1394)
Driver version         : $Rev$ James Goodwin <jamesg@filanet.com>
 
Module options         :
  max_speed            : S800
  max_sectors          : 255
  serialize_io         : no
  exclusive_login      : yes
 
Attached devices       :
  [Channel: 00, Id: 00, Lun: 00]  Direct-Access     Maxtor   5000XT
  [Channel: 00, Id: 01, Lun: 00]  Direct-Access     Maxtor   5000XT
  [Channel: 00, Id: 02, Lun: 00]  Direct-Access     Maxtor   5000XT
  [Channel: 00, Id: 03, Lun: 00]  Direct-Access     Maxtor   5000XT
  [Channel: 00, Id: 04, Lun: 00]  Direct-Access     Maxtor   5000XT
  [Channel: 00, Id: 05, Lun: 00]  Direct-Access     Maxtor   5000XT

Then I installed a second card and redistributed the disks as 2+4 among them,
with this setup I got no warnings.

I made a rough performance check as well with bonnie++, the 6 disks on the same
card showed a severe performance lost against the 2+4 setup:

####ext raid md1(4+2 disks on 2 cards)
------Sequential Output------ --Sequential Input- --Random-
Size K/sec %CP K/sec %CP K/sec %CP K/sec %CP K/sec %CP  /sec %CP
  1G 17916  78 25613  10 10940   4 22361  88 45036   9 411.0   2

#####ext raid md2(6 disks on the same card)
Size K/sec %CP K/sec %CP K/sec %CP K/sec %CP K/sec %CP  /sec %CP
  1G 10850  46 10412   3  4639   1 23740  91 25995   4 404.5   0


The IEEE source is taken from the www.linux1394.org's 2.4 branch CVS on 28th
April and compiled against a 2.4.21 kernel. 


I have already contacted  James Goodwin and he writes:
> That said, I took a quick look at the ohci code, and it appears that this is
> just a debug message... meaning that the packet can't be put into the
> transmit queue (as it's full - probably from a lot of disk activity). It is
> left on the pending queue, so next interrupt the driver will try again. But,
> you can post this to the linux1394-devel list, as it might make sense to
> change the size of the transmit queue.

regards,
Balazs Konya



