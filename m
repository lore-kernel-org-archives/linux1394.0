From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: External Firewire drive not mountable using submount
References: <200412201110.26935.v.augustin@web.de>
In-Reply-To: <200412201110.26935.v.augustin@web.de>
MIME-Version: 1.0
Message-Id: <200412201533.02569.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 06:34:06 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Monday 20 December 2004 11:10, Volker Augustin wrote:
> However, then hotplugging kind of kicks in and after that I see the
> partitions listed in /media/ but then "fdisk -l" tells me that the
> partition table is not valid.

I don't know about the hotplugging part, but my fdisk also tells me that 
the partition table is invalid (and it actually shows me a bad partition 
table with weird types and stuff). This is true for both 'fdisk' and 
'cfdisk'. However, I can mount everything without problems and 'sfdisk' 
for some reason says that the partition table is just fine and shows the 
partitions correctly, too.

So there seems to be something different about those SBP2 emulated disks 
that fdisk and cfdisk (and probably your submount) can't cope with, but 
sfdisk for some reason can. Maybe it's just my buggy driver, though (I'm 
still using 2.6.2 SBP2 because of the Multi-LUN problem).

Andreas



