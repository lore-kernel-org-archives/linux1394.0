From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 release coming
Message-ID: <20030715140209.GH20685@phunnypharm.org>
References: <20030712225405.GE450@phunnypharm.org> <20030715110252.104976d6.unrau@papillon.ru>
Mime-Version: 1.0
In-Reply-To: <20030715110252.104976d6.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 07:04:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

> 
> In libraw1394 raw1394.h file need add comment on -8 (or less than -2)
> return value:
>    return value <-2 indicates error, and errno is set to error code
> 

IMO, they should be changed to < 0 means error, and errno set in all
error cases. It could use EINVAL for the internal cases where the
representation and/or size are bad.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



