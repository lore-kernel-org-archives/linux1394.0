From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 and hw-address
Message-ID: <20030509134102.GQ679@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57DCF@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B775525306A57DCF@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 07:13:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>, 'Ramanathan' <rajamd@india.hp.com>

On Fri, May 09, 2003 at 02:54:59PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
> Hi All,
> 
> 1) The current driver registers the NODEID as the hw-addr. Since the 
> NODEID could change across a bus-reset, the arp cache could end up 
> being stale. This could cause delays/timeouts at application level. 
> 
> Wouldn't it be better to register a unique 6-byte "signature" based on 
> the 16 byte hw-address that we recieve in the 1394 ARP packet ?

No, it would be better to register the 8 byte EUI as the hw-addr. Linux
can do 8 byte hw-addr.

> 2) What we have noticed is that in linux, an ARP packet is not
> immediately sent after loading the driver or after a bus reset. The XP
> sends out an ARP packet immediately after a bus reset. If we can get 
> the linux eth1394 driver to send out ARP packets immediately after 
> driver load & bus-reset, that would also solve the problem. Then what
> is mentioned in #1 may not be required.

I think if you switch to the EUI, then this wont be needed. Windows is
known for it's excessive uneeded network traffic. I don't want Linux
being apart of that :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



