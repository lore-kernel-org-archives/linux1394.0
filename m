From: Ben Collins <bcollins@debian.org>
Subject: Re: Changes to hpsb_send_packet()
Message-ID: <20021021161028.GA540@phunnypharm.org>
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <m3wuobx01v.fsf@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <m3wuobx01v.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 09:11:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

> 
>         packet->generation = get_hpsb_generation(fi->host);
> 
> If a bus reset happened between filling out the packet and sending it,
> raw1394 will happily send out the packet to a wrong or non-existent
> node.  Use req->req.generation.

That looked kind of odd to me too (if not inconsistent with the rest of
the code). I've fixed it now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



