From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <1691317584.20041116194933@php-site.de>
Subject: Re: complete crash with SMP
In-Reply-To: <1064084332.20041115212810@php-site.de>
References: <20464.1100516962@www22.gmx.net>
 <1064084332.20041115212810@php-site.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 16 10:47:01 2004
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: martinvseverdingen@gmx.net, linux1394-devel@lists.sourceforge.net

Hi,

today I tried to tweak a little bit. I uncommented parts of the
Raw1394.c and/or Ohci1394.c. The only thing that was pretty
successful was to disable the complete DMA-transfer in the ohci
driver. After this everything worked except the ARM-transfer.
FCP-commands worked fine and when I crashed my user space application
nothing serious happened.
So I tried to disable the raw_write notification in raw1394.c and
after this. I crashed the user space-application and my PC hang up.
Isn't that weird that the crash of the user space application may
cause these problems.
(Crash of the user space application means only that no arm_unregister
was called and the device is still sending data to the PC.)
Conclusion the bug has to be inside the ohci1394.c. I still think it's
a locking behaviour.
 
best regards
Matthias




