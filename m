Message-ID: <3DB3AA61.3040508@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <20021020191121.GL696@phunnypharm.org> <3DB30405.1000102@ict.tuwien.ac.at> <20021020193634.GM696@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 00:25:27 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> For instance, if I wanted to implement an SBP-2 or HAVi device
> from userspace, as virtual capabilities of the host node, would this
> functionality make that possible? IOW, would I need this?

I do not know much about the internals of sbp-2, but about HAVi I can 
tell you: You can implement the basic HAVi functionality using our FCP 
mechanism, but there are some features that require this. So the answer 
is: Yes.

Manfred




