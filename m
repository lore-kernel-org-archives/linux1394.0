From: Ben Collins <bcollins@debian.org>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030630131152.GU501@phunnypharm.org>
References: <20030628144831.GE501@phunnypharm.org> <20030630134919.47890.qmail@web12006.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20030630134919.47890.qmail@web12006.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 07:29:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bradley Klinkradt <b_klinkradt@yahoo.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, "KR,RAMAPRASAD  (HP-India,ex2)" <ramaprasad.kr@hp.com>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Mon, Jun 30, 2003 at 06:49:19AM -0700, Bradley Klinkradt wrote:
> Is this not a problem with the fragmentation of
> packets by the linux box?  The conventional IP stack
> is being utilised, and this has been proven to work. 
> I expect that there is a problem in the determination
> of the value at which to fragment.
> 
> IMHO, it is the responsibility of the linux box to
> fragement packets according the the capabilities of
> the receiving device.  This is why the ARP packets
> contain an MREC field.  Before packets are transmitted
> the maximum amount of data that can be transmit by the
> sending device and maximun data that the receiver can
> receive should be compared, and the smaller of these
> two should be utilised for fragmentation.  

sender_max_rec in the ARP is defined as the value of the sender's
max_rec field in the bus info block. That has nothing to do with the
MTU. On my system the max_rec is 4096, and my MTU is only 1500.

Of course, we should be using that value for when to fragment using
rfc2734. However, that has nothing to do with Linux's IP fragmentation.
If it did, we wouldn't need to do fragmentation on our own.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



