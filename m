From: Herbert Schmid <sairia@phaidon.philo.at>
Reply-To: Herbert Schmid <sairia@gmx.net>
Subject: 1394 and linux 2.6.9 blocks scsi, too
Message-ID: <Pine.LNX.4.58.0410121605330.5122@phaidon.philo.at>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 12 07:39:06 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I've tried 2.6.9-rc3 some days ago with a DVD+Burner (LG) in a firewire 
case.

Simply turning the device on, blocks /proc/scsi/scsi. I've tried to do 
cat /proc/scsi/scsi
which I could not even kill -9. It was also impossible to use my usb-stick 
afterwards.

I've tried the tar-file from www.linux1394.org, too, but still didn't get 
anything working. 

I think it's a change outside your code, like somebody mentioned already.
(Maybe you should ask Andrew Morton to hold back the 2.6.9 release, till
things are clear?)

I switched back to 2.4, as things work fine here.

Sorry that I can't give you more information by now, but I've time for
additional tests by the end of the week.

Yours,
Herbert



======================================
Herbert Schmid, Specialised Journalist
Limmerstr. 80, 30451 Hannover, Germany
Phone: +49 511/123 66 82
EMail: sairia@gmx.net



