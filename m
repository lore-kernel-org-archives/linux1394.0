From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030626134439.GN8208@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 07:57:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Thu, Jun 26, 2003 at 04:00:37PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
> Hi Steve,
> 
> We've been doing some testing with the SVN 961 (linux-2.4 branch) version of
> code and given below are some notes:
> 
> 1. MTU
>    ===
> 
> The eth1394 driver advertises an MTU of 2032 to the above layer. This causes
> a problem when interoperating with XP. The ip1394 driver on XP seems to be
> setting the MTU to 1500. 
> 
> Because of that, when ping we XP with a pkt size of say 4096, the IP layer
> on Linux will fragment it based on the MTU of 2032 and send out IP dgrams >
> 1500 bytes. And it looks like when that happens XP does not like it and
> we'll not get any response back at all. Setting the MTU to 1500 in eth1394
> solves the problem.
> 
> So, I feel to interoperate properly with XP we'll need to set the MTU to
> 1500.

This sounds bogus. Either XP isn't advertising it's MTU properly, or we
aren't passing that information along properly to linux's eth layer.
Changing the default MTU is just a workaround. The real fix is needed
for this.

> 
> 2. Link Fragmentation - dg_size
>    ============================
> 
> According to rfc2734, the dg_size field in the link frag. header should be
> set to one less than length of the IP datagram. The current code sets it to
> the actual length. Because of that we noticed that when we force link frag.
> to happen, it does not work with XP (works fine with another Linux box).
> 
> To correct it, we made the following change:
> on the tx side, while formulating the header:
> -       hdr->ff.dg_size = dg_size;
> +       hdr->ff.dg_size = dg_size - 1 ;
> 
> and in the data handler function on the rx side :
> -           dg_size = hdr->ff.dg_size;
> +           dg_size = hdr->ff.dg_size + 1;
> 
> That fixes the problem.

Good catch.

> 3. ifconfig - HWaddr len
>    =====================
> After bringing up the interface we noticed that ifconfig -a prints a 16 byte
> HWaddr instead of 8-byte one. "arp -an" output shows 8-byte address
> properly. Shouldn't ifconfig -a also show an 8-byte address ? I am not sure
> whether that is correct. Looking into this.

That's just an assumption in ifconfig. It uses 128-bit for anything
that isn't 6 bytes in length like a normal. I think it has to do with
formatting. Nothing we can do about it.

> 4. Link Fragmentation - data corruption
>    ====================================
> 
> We have noticed some data corruption problem when we force link
> fragmentation. This can be quite easily reproduced in the following way:
> - load a driver with link frag. enforced on 2 linux boxes.
> - on one of them run the NetPIPE server with integrity check option
>   (./NPtcp -i)
> - on the other one, start the NetPIPE client with the intergrity check:
>   (./NPtcp -i -h <ip-addr-of-server>)
> - you will see that NetPIPE reports errors. Data corruption occurs even
>   with the "-s" option, for streaming (note that -s option has to be given
>   on both the server and client).
> 
> 5. Link Fragmentation - system hang
>    ================================
> 
> While looking to #4 above, we ran into this one. With Link frag. enforced,
> if you ping XP with a pkt size of say 4096, the system immediately hangs.
> Note that the same ping to another linux box works fine but with ~70% pkt
> loss.

Check the eth1394.c source. There's a comment about this. See if the
mentioned work-around helps.

> 6. Driver load/unload
>    ==================
> 
> While performing some tests, we noticed the following problem:
> After loading, on "ifup", at times, since the broadcast_channel validity bit
> will not be set yet, ether1394_init_bc() does a
> hpsb_iso_shutdown(priv->iso). After that when we unload the driver,
> ether1394_remove_host() also does hpsb_iso_shutdown(priv->iso) and that was
> resulting in kernel panic.
> 
> To fix this, after doing hpsb_iso_shutdown(priv->iso), reset priv->iso to
> NULL. And in the remove_host function, check for the pointer before calling
> hpsb_iso_shutdown().

Another good catch, thanks.

> Please let us know if you have any pointers/suggestions for items 3, 4 and
> 5.
> 
> I have attached the diff between 961 and our modified version which I guess
> will better describe some of the changes mentioned above. [Please ignore the
> verbose printfs that have been added for debugging].

I'll commit some of your patch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



