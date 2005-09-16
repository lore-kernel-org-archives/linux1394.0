From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: Firewire HD Enclosure using Genesys chip
References: <432A8EDE.7010407@users.sourceforge.net> <200509161452.23620.Andreas.Klauer@metamorpher.de> <432B175F.6040003@s5r6.in-berlin.de>
In-Reply-To: <432B175F.6040003@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200509162244.29000.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 13:45:29 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Friday 16 September 2005 21:05, Stefan Richter wrote:
> 15 MB/s is too little if it is what hdparm reports. More than 20 MB/s
> are usually measured on S400 attached harddisks, except old 2.5" disks.
> 15 MB/s are OK though if it went through a filesystem.

Which raises the question, why is it so little? ;)
Nah, I don't want to bother you, sorry about that.

`cp -vg' over filesystem actually reports higher values than hdparm when 
reading from the disk (16MiB/s as opposed to 15MB/s), don't know which one 
to believe. Writing is much slower at only 10-12MiB/s (the disk is nearly 
full though, so maybe that's an issue too, harder to get free blocks?)

I actually just found out I can get 20MB/s out of it, using some gap count 
lines with 1394commander which were posted some time ago on this mailing 
list. Yes, I'm just too lazy to bother with these things all the time...

Using this, cp (reading) says 21MiB/s, writing jumps between 13-19MiB/s, 
averaging at about 15MiB/s.

Oh well, it's fast enough for doing backups on hard disk and DVD ;-)

Regards,
Andreas Klauer



