From: Ben Collins <bcollins@debian.org>
Subject: Re: ia64
Message-ID: <20030728181420.GJ17019@phunnypharm.org>
References: <22173902.1059416140962.JavaMail.www@wwinf0303>
Mime-Version: 1.0
In-Reply-To: <22173902.1059416140962.JavaMail.www@wwinf0303>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 28 11:30:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: berlemont.hauw@wanadoo.fr
Cc: linux1394-devel@lists.sourceforge.net

> [root@itanium2 testlibraw]# gcc iso_transfert.c -oiso -lraw1394 -lpthread
> iso_transfert.c: In function `fonction_envoi':
> iso_transfert.c:68: warning: return makes pointer from integer without a cast

Source for this might help. I'd take a hard look at that compiler
warning. It's there for a reason :)

> - I'm also stuck with a problem of isochronous transfer. I manage to send data from a computer to an another but I am not able to realise full duplex communication. Each time, I have crashed the kernel !! If you want I can send you the code but it is unclear (I have tried nearly everything). I hope you won't find this question too simple but I have just begun to program the 1394 port.

How are you trying to do this? And how do you mean "crashed the kernel".
DId it lockup solid, or did it spit out some debug messages or an oops?
Providing that would help.

Also, what kernel are you using, and which version of ieee1394 drivers?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



