From: Ben Collins <bcollins@debian.org>
Subject: Re: creative zen firewire driver
Message-ID: <20030324001247.GK29859@phunnypharm.org>
References: <1048355899.20562.17.camel@localhost> <20030323080022.69246.qmail@web21512.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20030323080022.69246.qmail@web21512.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 23 16:15:28 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ???????? ?????????? <nikos_kalogridis@yahoo.gr>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

On Sun, Mar 23, 2003 at 08:00:22AM +0000, ???????? ?????????? wrote:
> 
> I am not 100% sure about that sbp2 is not what zen uses but I couldn't make sbp2 recognize the zen at least not in kernel 2.4.20. It would be easier if i had the sbp2 spec which i do not to check it against my communication dump files in windows. Is there any kind of handshake which all sbp2 conforming devices do? Anyway I also think that if zen was an sbp2 device windows would use it as one.
> As for the links they use in their implementation the USB bus so I dont see any kind of use of them apart from the high level functionality they provide in order to have an idea of what the jukeboxes in general are capable of doing.
> Anyway as you said zen is cheaper than ipod (if you dont mind the smaller lcd screen) and it is very easy to upgrade its 20gb capacity up to 60gb (as far as I know) by simply buying an 2.5" hd and replacing it with the one that i has which is quite nice.
>  Dan Dennedy <dan@dennedy.org> wrote:Are you sure its not just a FAT32 partition that can be accessed using
> the sbp2 firewire driver and sd_mod? Unlike USB, where there are so many
> vendor- and model-specific protocols, nearly everything on firewire at
> least attempts to follow well-established standards. 
> Also, http://libnjb.sourceforge.net/ and http://njbfs.sourceforge.net/
> may be helpful. It looks cool, and I might buy one as it is
> significantly cheaper than an iPod. Do you already own one?

The output in /proc/bus/ieee1394/devices would be helpful.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



