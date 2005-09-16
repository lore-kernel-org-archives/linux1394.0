From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2.serialize_io (was Re: Firewire HD Enclosure using Genesys chip)
Message-ID: <20050916221131.GB17047@swissdisk.com>
References: <432A8EDE.7010407@users.sourceforge.net> <200509161452.23620.Andreas.Klauer@metamorpher.de> <432B175F.6040003@s5r6.in-berlin.de> <200509162244.29000.Andreas.Klauer@metamorpher.de> <432B4EF8.9000905@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <432B4EF8.9000905@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 16:19:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Other random ideas:
>  - automatically switch to serialized I/O if a certain number of
>    commands had to be aborted (although I do not know yet whether this
>    can be tuned while the scsi_host is already in action)

I think this can be done. Thing is, it would be nice to do on a per device
basis. Right now, it's all or none.

>  - switch to serialized I/O based on a blacklist of known bad firmwares
>    (hard to make it specific to firmwares, maintenance nightmare, and
>    not very useful to end users)

Yeah, way too much time involved. Required people to actually tell us they
required this.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



