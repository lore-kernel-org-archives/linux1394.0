Message-ID: <53F66757C6B0D411AA0F00508BA58DFE3A952D@FILE>
From: Ole Hansen <ole@danelec.dk>
Subject: RE: 200GB WD drive only 137GB usable
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:49:08 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello

I think IOI has a bridge supporting LBA48:

FW-142AS-WP

http://www.ioi1394.com/products/proddetail.asp?ProdCategory=FireWire_to_IDE_
Bridge_Board&ProdName=FW-142AS-WP

best regards

ole@danelec.dk

* danelec electronics a/s
* Blokken 44
* DK-3460 Birkeroed
* DENMARK
 * Phone: +45 45821879
  * Fax:  +45 45821979
   * Email: ole@danelec.dk
    * http://www.danelec.dk
     * ftp://ftp.danelec.dk
      * Radio call sign: oz1jru
       ***************************************************************
       *    If you seek luck, luck will strike you ..... 8o)         *
       ***************************************************************



> -----Original Message-----
> From: Ben Collins [mailto:bcollins@debian.org]
> Sent: 13. marts 2003 23:24
> To: Linux1394-Devel
> Subject: Re: 200GB WD drive only 137GB usable
> 
> 
> On Thu, Mar 13, 2003 at 11:02:55PM +0100, Martin Mueller wrote:
> > Hi,
> > 
> > first of all my thanks to all of the ieee1394 developers for their
> > good work. I'm one of those numerous people you never hear of, until
> > they run into a problem ... :-)
> > 
> > I use Linux-ieee1394 only to access sbp-2 drives (IDE -> firewire).
> > 
> > Today I got a 200GB Western Digital drive from a friend to 
> copy him a
> > debian mirror onto it. Sticking it into my external DataFab FireWire
> > enclosure and into the bus, the Linux kernel recognizes the 
> disk only
> > as an 137GB drive (268435455 sectors). 
> > 
> > The bridge is an Oxford Semiconductor 911, so my question 
> is, what is
> > the reason, the disk shows only up as a 137GB drive? Is it 
> the Oxford
> > bridge, SCSI stack or the sbp2 module?
> > 
> > If it's the oxford bridge, then my question is if there are any
> > firewire <-> ide bridges, that support larger disks than 137GB?
> 
> It's the bridge. You need to find one that supports LBA48. I 
> don't know
> of any personally.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open! 
> Get cracking and register here for some mind boggling fun and 
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



