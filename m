From: Ben Collins <bcollins@debian.org>
Subject: Re: Changes to hpsb_send_packet()
Message-ID: <20021020193634.GM696@phunnypharm.org>
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <20021020191121.GL696@phunnypharm.org> <3DB30405.1000102@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DB30405.1000102@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 12:37:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Sun, Oct 20, 2002 at 09:29:09PM +0200, Manfred Weihs wrote:
> Ben Collins wrote:
> >>So I added more transparency to the core and took advantage of that 
> >>mechanism in my extensions to raw1394, that allow response generation 
> >>from user space.
> >
> >
> >Basically this part allows for userspace level implementations of
> >devices, correct?
> 
> It allows the implementation of all kinds of applications, that handle 
> asynchronous requests in userspace and generate the responses. So you 
> need this, if you want to serve read requests from user space (for write 
> request, you might be able to handle them similar to our fcp mechanism 
> in some applications).

For instance, if I wanted to implement an SBP-2 or HAVi device
from userspace, as virtual capabilities of the host node, would this
functionality make that possible? IOW, would I need this?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



