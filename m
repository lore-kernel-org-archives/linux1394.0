Subject: Re: creative zen firewire driver
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030322115012.74862.qmail@web21501.mail.yahoo.com>
References: <20030322115012.74862.qmail@web21501.mail.yahoo.com>
Message-Id: <1048355899.20562.17.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 22 10:00:10 2003
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: nikos_kalogridis@yahoo.gr
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Are you sure its not just a FAT32 partition that can be accessed using
the sbp2 firewire driver and sd_mod? Unlike USB, where there are so many
vendor- and model-specific protocols, nearly everything on firewire at
least attempts to follow well-established standards. 
Also, http://libnjb.sourceforge.net/ and http://njbfs.sourceforge.net/
may be helpful. It looks cool, and I might buy one as it is
significantly cheaper than an iPod. Do you already own one?

On Sat, 2003-03-22 at 06:50, Νικόλαος Καλογρίδης wrote:
> I am planning on trying to build a driver for the firewire interface
> of the creative zen jukebox. Probably build a user space library on
> top of libraw1394 to provide a set of functions. It is going to be
> difficult as I will have to reverse engineer the jukebox protocol. Any
> ideas, suggestions or even help is more than welcome.
> 
> P.S. It would also be nice to build a unified api library for that
> kind of devices.






