From: Olaf Hering <olh@suse.de>
Subject: Re: some notes on eth1394 testing
Message-ID: <20030626162744.GA12699@suse.de>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 09:28:15 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

 On Thu, Jun 26, KR,RAMAPRASAD (HP-India,ex2) wrote:

> 3. ifconfig - HWaddr len
>    =====================
> After bringing up the interface we noticed that ifconfig -a prints a 16 byte
> HWaddr instead of 8-byte one. "arp -an" output shows 8-byte address
> properly. Shouldn't ifconfig -a also show an 8-byte address ? I am not sure
> whether that is correct. Looking into this.

ifconfig is obsolete.
use 'ip' instead.

-- 
USB is for mice, FireWire is for men!



