From: Ben Collins <bcollins@debian.org>
Subject: Re: Changes to hpsb_send_packet()
Message-ID: <20021021192710.GK536@phunnypharm.org>
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <m3wuobx01v.fsf@localhost.localdomain> <20021021161028.GA540@phunnypharm.org> <3DB45315.2070205@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DB45315.2070205@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 12:28:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Mon, Oct 21, 2002 at 09:18:45PM +0200, Manfred Weihs wrote:
> Ben Collins wrote:
> >>       packet->generation = get_hpsb_generation(fi->host);
> >>
> >>If a bus reset happened between filling out the packet and sending it,
> >>raw1394 will happily send out the packet to a wrong or non-existent
> >>node.  Use req->req.generation.
> >
> >
> >That looked kind of odd to me too (if not inconsistent with the rest of
> >the code). I've fixed it now.
> 
> OK. That was definitely a bugfix in raw1394_handle_async_send.
> But I think, it was intended in raw1394_handle_iso_send (from where I 
> copied some code, when implementing raw1394_handle_async_send). The 
> reason is probably, that isochronous transmission is broadcast and 
> therefore there is no single destination node id and therefore we need 
> no generation (so we send the packet, even if the userspace application 
> has not yet handled the busreset und updated its generation). We can of 
> course discuss, whether that is good design (it introduces another race 
> condition anyway), but I think, that Andreas intended this.

Does the ISO code path check the packet generation? If so, then there is
problems elsewhere anyway.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



