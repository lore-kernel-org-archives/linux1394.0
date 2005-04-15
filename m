Message-ID: <425F7331.6060805@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: eth1394
References: <1608f4d70504141516f9ab067@mail.gmail.com>
In-Reply-To: <1608f4d70504141516f9ab067@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 15 00:56:08 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Boris Maryshev <borkee@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Boris Maryshev wrote:
> Hi!
> 
> I'm trying to set up ethernet-over-firewire connection between two computers.
> 
> I have successfully configured interfaces on both machines (eth2,
> 192.168.222.1, Linux 2.4.27 vs. eth1, 192.168.222.2,  Linux 2.6.11;
> MTU is 170 for both) and I'm trying to ping one another.

Linux 2.4.27 kernels eth1394 is compatible only to linux 2.4 and to 
nothing else. Linux 2.6 works fine with other Linux2.6, WinXP and MacOS.

So you need to upgrade the 2.4 kernel to 2.6

  /Arne



