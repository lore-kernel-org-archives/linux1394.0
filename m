Message-ID: <4794EB72.3040308@monom.org>
Date: Mon, 21 Jan 2008 19:58:58 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: ISO transmit issues (old stack)
References: <4794659E.6020408@joow.be>
	<4794E64F.8030803@monom.org>	<4794E77B.70803@joow.be>
	<4794E9C1.5040204@monom.org>
In-Reply-To: <4794E9C1.5040204@monom.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

> With 1024/1000 it runs also fine.
> With 2048/1000 dito
> With 4096/1000 it hangs. dmesg gives me:

Stupid me. 4096 is a bit too large.

With 3900/1000 it hangs after a while (cycle=4805 count=487500).
Lot's of 

ohci1394: fw-host0: IT DMA error - OHCI error code 0x04

in dmesg. BTW, I'm running 2.6.24-rc5.



