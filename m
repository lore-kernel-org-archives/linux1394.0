Subject: Re: svn version 1063
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F6F392F.5030102@ict.tuwien.ac.at>
References: <1064251929.6656.18.camel@stevek.acms.com>
	 <3F6F392F.5030102@ict.tuwien.ac.at>
Message-Id: <1064254379.6656.21.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 22 11:14:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-09-22 at 11:02, Manfred Weihs wrote:
> Steve Kinneberg wrote:
> > Am I missing something or should the change below, committed in 1063, be
> > applied to the other cases in handle_incoming_packet()?
> 
> If we call the macro PREP_REPLY_PACKET, we should either call 
> send_packet_nocare or free_hpsb_packet. The special case of TCODE_READB 
> and TCODE_LOCK_REQUEST is, that we allocate the packet _before_ calling 
> the corresponding highlevel_* function. In all other cases this 
> allocation only happens, if we already know, that we have to send a 
> response packet.
> 
> Manfred

Thanks.
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




